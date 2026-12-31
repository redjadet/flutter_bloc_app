import {
  ArgumentsHost,
  Catch,
  ExceptionFilter,
  HttpException,
} from '@nestjs/common';

interface ExpressJsonResponse {
  status(statusCode: number): ExpressJsonResponse;
  json(body: { readonly code: string }): void;
}

type ErrorBody = { readonly code: string };

const SAFE_PAIRS = new Set<string>([
  '400:invalid_input',
  '400:invalid_reason',
  '401:not_authenticated',
  '403:not_authorized',
  '404:appointment_not_found',
  '404:therapist_not_found',
  '409:slot_unavailable',
  '409:request_conflict',
  '503:upstream_unavailable',
]);

@Catch()
export class TherapyHttpErrorFilter implements ExceptionFilter {
  catch(exception: unknown, host: ArgumentsHost): void {
    const response = host.switchToHttp().getResponse<ExpressJsonResponse>();
    const mapped = mapException(exception);
    response.status(mapped.status).json({ code: mapped.code });
  }
}

function mapException(exception: unknown): { status: number; code: string } {
  if (exception instanceof HttpException) {
    const status = exception.getStatus();
    const safeCode = readSafeCode(status, exception.getResponse());
    if (safeCode !== undefined) {
      return { status, code: safeCode };
    }
    return fallbackForStatus(status);
  }

  const status = readStatus(exception);
  if (status === 400 || status === 413 || status === 404) {
    return fallbackForStatus(status);
  }
  if (isJsonParserPayloadError(exception)) {
    if (status === 413 || readType(exception) === 'entity.too.large') {
      return { status: 413, code: 'invalid_input' };
    }
    return { status: 400, code: 'invalid_input' };
  }
  return { status: 503, code: 'upstream_unavailable' };
}

function fallbackForStatus(status: number): { status: number; code: string } {
  if (status === 400) {
    return { status: 400, code: 'invalid_input' };
  }
  if (status === 404) {
    return { status: 404, code: 'route_not_found' };
  }
  if (status === 413) {
    return { status: 413, code: 'invalid_input' };
  }
  return { status: 503, code: 'upstream_unavailable' };
}

function readSafeCode(status: number, payload: string | object): string | undefined {
  if (typeof payload !== 'object' || payload === null || Array.isArray(payload)) {
    return undefined;
  }
  const code = (payload as { code?: unknown }).code;
  if (typeof code !== 'string') {
    return undefined;
  }
  if (!SAFE_PAIRS.has(`${status}:${code}`)) {
    return undefined;
  }
  return code;
}

function isRecord(value: unknown): value is Record<string, unknown> {
  return typeof value === 'object' && value !== null;
}

function readStatus(exception: unknown): number | undefined {
  if (!isRecord(exception)) {
    return undefined;
  }
  const status = exception.status ?? exception.statusCode;
  return typeof status === 'number' && Number.isInteger(status) ? status : undefined;
}

function readType(exception: unknown): string | undefined {
  if (!isRecord(exception)) {
    return undefined;
  }
  return typeof exception.type === 'string' ? exception.type : undefined;
}

function isJsonParserPayloadError(exception: unknown): boolean {
  const type = readType(exception);
  if (type !== undefined && type.startsWith('entity.')) {
    return true;
  }
  if (!isRecord(exception)) {
    return false;
  }
  const isSyntax =
    exception instanceof SyntaxError || exception.name === 'SyntaxError';
  if (!isSyntax) {
    return false;
  }
  return readStatus(exception) === 400 || Object.prototype.hasOwnProperty.call(exception, 'body');
}
