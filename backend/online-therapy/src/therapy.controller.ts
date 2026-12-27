import {
  Body,
  Controller,
  Get,
  Headers,
  HttpCode,
  Param,
  Post,
  Query,
} from '@nestjs/common';
import { fail, SupabaseGateway } from './supabase';

const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
const DAY = /^\d{4}-\d{2}-\d{2}$/;
const ROLES = new Set(['client', 'therapist', 'admin']);

function trimMessageBody(body: string): string {
  const isAsciiWhitespace = (code: number): boolean =>
    code === 0x20 || (code >= 0x09 && code <= 0x0d);

  let start = 0;
  let end = body.length;
  while (start < end && isAsciiWhitespace(body.charCodeAt(start))) {
    start++;
  }
  while (end > start && isAsciiWhitespace(body.charCodeAt(end - 1))) {
    end--;
  }
  return body.slice(start, end);
}

@Controller()
export class TherapyController {
  constructor(private readonly gateway: SupabaseGateway) {}

  @Get('me')
  async me(
    @Headers('authorization') sessionHeader: string | undefined,
  ): Promise<{ id: string; role: string }> {
    const userId = await this.gateway.verify(sessionHeader);
    const rows = this.rows(
      await this.gateway.rpc('therapy_me', sessionHeader, {}),
    );
    if (rows.length !== 1) {
      fail(503, 'upstream_unavailable');
    }

    const row = this.record(rows[0]);
    if (
      typeof row.id !== 'string' ||
      !UUID.test(row.id) ||
      row.id.toLowerCase() !== userId.toLowerCase()
    ) {
      fail(503, 'upstream_unavailable');
    }
    if (typeof row.role !== 'string' || !ROLES.has(row.role)) {
      fail(503, 'upstream_unavailable');
    }

    return { id: row.id, role: row.role };
  }

  @Get('therapists')
  async therapists(
    @Headers('authorization') sessionHeader: string | undefined,
  ): Promise<Record<string, unknown>[]> {
    await this.gateway.verify(sessionHeader);
    return this.rows(
      await this.gateway.rpc('therapy_therapists', sessionHeader, {}),
    );
  }

  @Get('therapists/:id/availability')
  async availability(
    @Headers('authorization') sessionHeader: string | undefined,
    @Param('id') id: string,
    @Query('date') date: string | string[] | undefined,
  ): Promise<Record<string, unknown>[]> {
    await this.gateway.verify(sessionHeader);
    const therapistId = this.uuid(id);
    const day = this.day(date);
    return this.rows(
      await this.gateway.rpc('therapy_availability', sessionHeader, {
        p_therapist_id: therapistId,
        p_day: day,
      }),
    );
  }

  @Get('appointments')
  async appointments(
    @Headers('authorization') sessionHeader: string | undefined,
  ): Promise<Record<string, unknown>[]> {
    await this.gateway.verify(sessionHeader);
    return this.rows(
      await this.gateway.rpc('therapy_appointments', sessionHeader, {}),
    );
  }

  @Post('appointments')
  @HttpCode(200)
  async book(
    @Headers('authorization') sessionHeader: string | undefined,
    @Headers('idempotency-key') idempotencyKey: string | string[] | undefined,
    @Body() body: unknown,
  ): Promise<{ id: string }> {
    await this.gateway.verify(sessionHeader);
    const slotId = this.uuid(this.exact(body, 'slotId').slotId);
    const requestId = this.uuid(idempotencyKey);
    return {
      id: this.scalar(
        await this.gateway.rpc('therapy_book', sessionHeader, {
          p_slot_id: slotId,
          p_request_id: requestId,
        }),
      ),
    };
  }

  @Post('appointments/:id/cancel')
  @HttpCode(200)
  async cancel(
    @Headers('authorization') sessionHeader: string | undefined,
    @Param('id') id: string,
    @Body() body: unknown,
  ): Promise<{ id: string }> {
    await this.gateway.verify(sessionHeader);
    const appointmentId = this.uuid(id);
    const reason = this.reason(this.exact(body, 'reason').reason);
    return {
      id: this.scalar(
        await this.gateway.rpc('therapy_cancel', sessionHeader, {
          p_appointment_id: appointmentId,
          p_reason: reason,
        }),
      ),
    };
  }

  @Get('appointments/:id/messages')
  async listAppointmentMessages(
    @Headers('authorization') sessionHeader: string | undefined,
    @Param('id') id: unknown,
    @Query('limit') limit: unknown,
  ) {
    await this.gateway.verify(sessionHeader);
    const appointmentId = this.uuid(id);
    let parsedLimit = 50;
    if (limit !== undefined) {
      if (typeof limit !== 'string' || !/^(?:[1-9][0-9]?|100)$/.test(limit)) {
        fail(400, 'invalid_input');
      }
      parsedLimit = Number(limit);
    }
    const response = await this.gateway.rpc('therapy_list_messages', sessionHeader, {
      p_appointment_id: appointmentId,
      p_limit: parsedLimit,
    });
    return this.rows(response);
  }

  @Post('appointments/:id/messages')
  @HttpCode(200)
  async sendAppointmentMessage(
    @Headers('authorization') sessionHeader: string | undefined,
    @Headers('idempotency-key') idempotencyKey: string | string[] | undefined,
    @Param('id') id: unknown,
    @Body() body: unknown,
  ) {
    await this.gateway.verify(sessionHeader);
    const appointmentId = this.uuid(id);
    const requestId = this.uuid(idempotencyKey);
    const record = this.exact(body, 'body');
    if (typeof record.body !== 'string') {
      fail(400, 'invalid_input');
    }
    const messageBody = trimMessageBody(record.body);
    if (messageBody.length === 0 || [...messageBody].length > 2000) {
      fail(400, 'invalid_input');
    }
    const response = await this.gateway.rpc('therapy_send_message', sessionHeader, {
      p_appointment_id: appointmentId,
      p_request_id: requestId,
      p_body: messageBody,
    });
    return { id: this.scalar(response) };
  }

  @Post('appointments/:id/video-access')
  @HttpCode(200)
  async issueVideoAccess(
    @Headers('authorization') sessionHeader: string | undefined,
    @Param('id') id: unknown,
  ): Promise<{ grantId: string; expiresAt: string }> {
    await this.gateway.verify(sessionHeader);
    const rows = this.rows(await this.gateway.rpc('therapy_issue_video_access', sessionHeader, {
      p_appointment_id: this.uuid(id),
    }));
    if (rows.length !== 1) fail(503, 'upstream_unavailable');
    const row = rows[0];
    if (!row || typeof row.expires_at !== 'string' || !Number.isFinite(Date.parse(row.expires_at))) {
      fail(503, 'upstream_unavailable');
    }
    return { grantId: this.scalar(row.grant_id), expiresAt: row.expires_at };
  }

  @Post('video-access/:id/validate')
  @HttpCode(200)
  async validateVideoAccess(
    @Headers('authorization') sessionHeader: string | undefined,
    @Param('id') id: unknown,
  ): Promise<{ valid: true }> {
    await this.gateway.verify(sessionHeader);
    const result = await this.gateway.rpc('therapy_validate_video_access', sessionHeader, {
      p_grant_id: this.uuid(id),
    });
    if (result !== true) fail(503, 'upstream_unavailable');
    return { valid: true };
  }

  @Get('admin/therapists')
  async verificationCandidates(@Headers('authorization') sessionHeader: string | undefined): Promise<Record<string, unknown>[]> {
    await this.gateway.verify(sessionHeader);
    return this.rows(await this.gateway.rpc('therapy_verification_candidates', sessionHeader, {}));
  }

  @Get('admin/audit')
  async audit(@Headers('authorization') sessionHeader: string | undefined): Promise<Record<string, unknown>[]> {
    await this.gateway.verify(sessionHeader);
    return this.rows(await this.gateway.rpc('therapy_audit', sessionHeader, {}));
  }

  @Post('admin/therapists/:id/verification')
  @HttpCode(200)
  async setTherapistVerification(
    @Headers('authorization') sessionHeader: string | undefined,
    @Param('id') id: string,
    @Body() body: unknown,
  ): Promise<{ verified: boolean }> {
    await this.gateway.verify(sessionHeader);
    const record = this.exact(body, 'verified');
    if (typeof record.verified !== 'boolean') fail(400, 'invalid_input');
    const result = await this.gateway.rpc('therapy_set_therapist_verified', sessionHeader, {
      p_therapist_id: this.uuid(id),
      p_verified: record.verified,
    });
    if (typeof result !== 'boolean') fail(503, 'upstream_unavailable');
    return { verified: result };
  }

  private uuid(value: unknown): string {
    if (typeof value !== 'string' || !UUID.test(value)) {
      fail(400, 'invalid_input');
    }
    return value;
  }

  private day(value: unknown): string {
    if (typeof value !== 'string' || !DAY.test(value)) {
      fail(400, 'invalid_input');
    }
    const parsed = new Date(`${value}T00:00:00.000Z`);
    if (
      Number.isNaN(parsed.getTime()) ||
      parsed.toISOString().slice(0, 10) !== value
    ) {
      fail(400, 'invalid_input');
    }
    return value;
  }

  private exact(body: unknown, key: string): Record<string, unknown> {
    if (body === null || typeof body !== 'object' || Array.isArray(body)) {
      fail(400, 'invalid_input');
    }
    const record = body as Record<string, unknown>;
    const keys = Object.keys(record);
    if (keys.length !== 1 || keys[0] !== key) {
      fail(400, 'invalid_input');
    }
    return record;
  }

  private reason(value: unknown): string {
    if (typeof value !== 'string') {
      fail(400, 'invalid_input');
    }
    const trimmed = value.trim();
    const length = Array.from(trimmed).length;
    if (length < 1 || length > 256) {
      fail(400, 'invalid_reason');
    }
    return trimmed;
  }

  private rows(value: unknown): Record<string, unknown>[] {
    if (!Array.isArray(value)) {
      fail(503, 'upstream_unavailable');
    }
    return value.map((row) => this.record(row));
  }

  private record(value: unknown): Record<string, unknown> {
    if (value === null || typeof value !== 'object' || Array.isArray(value)) {
      fail(503, 'upstream_unavailable');
    }
    const row = value as Record<string, unknown>;
    if ('id' in row && (typeof row.id !== 'string' || !UUID.test(row.id))) {
      fail(503, 'upstream_unavailable');
    }
    return row;
  }

  private scalar(value: unknown): string {
    if (typeof value !== 'string' || !UUID.test(value)) {
      fail(503, 'upstream_unavailable');
    }
    return value;
  }
}
