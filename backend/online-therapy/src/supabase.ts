import { HttpException, Inject, Injectable } from '@nestjs/common';

export interface TherapySettings {
  supabaseOrigin: string;
  publishableKey: string;
  webOrigin?: string;
}

export const THERAPY_SETTINGS = 'THERAPY_SETTINGS';

export type TherapyRpc =
  | 'therapy_me'
  | 'therapy_therapists'
  | 'therapy_availability'
  | 'therapy_book'
  | 'therapy_appointments'
  | 'therapy_cancel'
  | 'therapy_verification_candidates'
  | 'therapy_audit'
  | 'therapy_set_therapist_verified'
  | 'therapy_list_messages'
  | 'therapy_send_message'
  | 'therapy_issue_video_access'
  | 'therapy_validate_video_access';

const AUTH_SCHEME = 'bearer';
const REQUEST_TIMEOUT_MS = 10_000;
const UUID_PATTERN =
  /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
const UNSAFE_TOKEN = /[,\u0000-\u001F\u007F]/;

export function fail(status: number, code: string): never {
  throw new HttpException({ code }, status);
}

function originBase(origin: string): string {
  return origin.endsWith('/') ? origin.slice(0, -1) : origin;
}

function requireSessionHeader(sessionHeader: string | undefined): string {
  if (typeof sessionHeader !== 'string' || sessionHeader.length === 0) {
    fail(401, 'not_authenticated');
  }

  const parts = sessionHeader.split(' ');
  if (parts.length !== 2) {
    fail(401, 'not_authenticated');
  }

  const scheme = parts[0] ?? '';
  const token = parts[1] ?? '';
  if (
    scheme.length === 0 ||
    scheme.toLowerCase() !== AUTH_SCHEME ||
    token.length === 0 ||
    /\s/.test(token) ||
    UNSAFE_TOKEN.test(token)
  ) {
    fail(401, 'not_authenticated');
  }

  return sessionHeader;
}

function buildHeaders(
  sessionHeader: string,
  publishableKey: string,
  jsonBody: boolean,
): Headers {
  const headers = new Headers();
  headers.set('Authorization', sessionHeader);
  headers.set('apikey', publishableKey);
  if (jsonBody) {
    headers.set('Content-Type', 'application/json');
    headers.set('Accept', 'application/json');
  }
  return headers;
}

async function upstreamFetch(url: string, init: RequestInit): Promise<Response> {
  try {
    return await fetch(url, {
      ...init,
      signal: AbortSignal.timeout(REQUEST_TIMEOUT_MS),
      redirect: 'error',
    });
  } catch {
    fail(503, 'upstream_unavailable');
  }
}

async function readJson(response: Response): Promise<unknown> {
  try {
    return await response.json();
  } catch {
    fail(503, 'upstream_unavailable');
  }
}

function mapRpcFailure(
  body: unknown,
  status: number,
): { status: number; code: string } | null {
  if (typeof body !== 'object' || body === null) {
    return null;
  }

  const code = 'code' in body ? body.code : undefined;
  const message = 'message' in body ? body.message : undefined;

  if (status === 401 && (code === 'PGRST301' || code === 'PGRST303')) {
    return { status: 401, code: 'not_authenticated' };
  }

  if (typeof code !== 'string' || typeof message !== 'string') {
    return null;
  }

  if (code === '28000' && message === 'not_authenticated') {
    return { status: 401, code: 'not_authenticated' };
  }
  if (code === '42501' && message === 'not_authorized') {
    return { status: 403, code: 'not_authorized' };
  }
  if (code === 'P0001' && message === 'therapist_not_found') {
    return { status: 404, code: 'therapist_not_found' };
  }
  if (code === 'P0001' && message === 'appointment_not_found') {
    return { status: 404, code: 'appointment_not_found' };
  }
  if (code === 'P0001' && message === 'slot_unavailable') {
    return { status: 409, code: 'slot_unavailable' };
  }
  if (code === 'P0001' && message === 'request_conflict') {
    return { status: 409, code: 'request_conflict' };
  }
  if (code === '22023' && message === 'invalid_input') {
    return { status: 400, code: 'invalid_input' };
  }
  if (code === '22023' && message === 'invalid_reason') {
    return { status: 400, code: 'invalid_reason' };
  }

  return null;
}

@Injectable()
export class SupabaseGateway {
  constructor(
    @Inject(THERAPY_SETTINGS) private readonly settings: TherapySettings,
  ) {}

  private requireSettings(): TherapySettings {
    const settings = this.settings;
    if (
      !settings ||
      typeof settings.supabaseOrigin !== 'string' ||
      settings.supabaseOrigin.length === 0 ||
      typeof settings.publishableKey !== 'string' ||
      settings.publishableKey.length === 0
    ) {
      fail(503, 'upstream_unavailable');
    }
    return settings;
  }

  async verify(sessionHeader: string | undefined): Promise<string> {
    const header = requireSessionHeader(sessionHeader);
    const settings = this.requireSettings();
    const response = await upstreamFetch(
      `${originBase(settings.supabaseOrigin)}/auth/v1/user`,
      {
        method: 'GET',
        headers: buildHeaders(header, settings.publishableKey, false),
      },
    );

    if (response.status === 401) {
      fail(401, 'not_authenticated');
    }
    if (!response.ok) {
      fail(503, 'upstream_unavailable');
    }

    const payload = await readJson(response);
    if (
      typeof payload !== 'object' ||
      payload === null ||
      !('id' in payload) ||
      typeof payload.id !== 'string' ||
      !UUID_PATTERN.test(payload.id)
    ) {
      fail(503, 'upstream_unavailable');
    }

    return payload.id;
  }

  async rpc(
    name: TherapyRpc,
    sessionHeader: string | undefined,
    args: Record<string, unknown> = {},
  ): Promise<unknown> {
    const header = requireSessionHeader(sessionHeader);
    const settings = this.requireSettings();

    // Forward the caller's session so PostgreSQL can enforce role and ownership.
    const response = await upstreamFetch(
      `${originBase(settings.supabaseOrigin)}/rest/v1/rpc/${name}`,
      {
        method: 'POST',
        headers: buildHeaders(header, settings.publishableKey, true),
        body: JSON.stringify(args),
      },
    );

    if (response.ok) {
      return await readJson(response);
    }

    let failureBody: unknown = null;
    try {
      failureBody = await response.json();
    } catch {
      failureBody = null;
    }

    const mapped = mapRpcFailure(failureBody, response.status);
    if (mapped) {
      fail(mapped.status, mapped.code);
    }

    fail(503, 'upstream_unavailable');
  }
}
