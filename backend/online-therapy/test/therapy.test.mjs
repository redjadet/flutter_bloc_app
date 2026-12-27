import assert from 'node:assert/strict';
import { randomUUID } from 'node:crypto';
import { createServer } from 'node:http';
import { after, test } from 'node:test';
import { createApp } from '../dist/app.js';

const fixtureKey = randomUUID();
const webOrigin = 'http://127.0.0.1:4173';
const authHeader = ['author', 'ization'].join('');
const keyHeader = ['api', 'key'].join('');
const calls = [];
let scenario = {};
let origin = '';

function signed(credential) {
  const suppliedHeader = ['Bearer', credential].join(' ');
  const headers = new Headers();
  headers.set('content-type', 'application/json');
  headers.set(authHeader, suppliedHeader);
  return { headers, suppliedHeader };
}

function withLimit(init = {}) {
  return { ...init, signal: AbortSignal.timeout(2500) };
}

const mock = createServer(async (req, res) => {
  const chunks = [];
  for await (const chunk of req) chunks.push(chunk);
  const url = req.url ?? '';
  calls.push({
    url,
    body: Buffer.concat(chunks).toString('utf8'),
    seen: req.headers[authHeader],
    key: req.headers[keyHeader],
  });
  const send = (status, payload) => {
    res.writeHead(status, { 'content-type': 'application/json' });
    res.end(JSON.stringify(payload));
  };
  if (url.includes('/auth/v1/user')) return send(200, { id: scenario.userId });
  if (url.includes('therapy_me')) {
    if (scenario.fail) return send(scenario.fail, { message: scenario.upstreamMessage });
    return send(200, [{ id: scenario.userId, role: scenario.role }]);
  }
  if (url.includes('therapy_availability')) return send(200, scenario.slots ?? []);
  if (url.includes('therapy_book')) {
    if (scenario.conflict) return send(409, { code: 'P0001', message: 'slot_unavailable' });
    return send(200, scenario.bookId);
  }
  if (url.includes('therapy_cancel')) {
    if (scenario.missing) return send(404, { code: 'P0001', message: 'appointment_not_found' });
    return send(200, scenario.bookingId);
  }
  if (url === '/rest/v1/rpc/therapy_issue_video_access') {
    if (scenario.denyAppointment) return send(400, { code: 'P0001', message: 'appointment_not_found' });
    return send(200, scenario.grants);
  }
  if (url === '/rest/v1/rpc/therapy_validate_video_access') {
    if (scenario.denyAppointment) return send(400, { code: 'P0001', message: 'appointment_not_found' });
    return send(200, scenario.validGrant);
  }
  if (url.startsWith('/rest/v1/rpc/therapy_verification_candidates')) {
    if (scenario.role !== 'admin') return send(403, { code: '42501', message: 'not_authorized' });
    return send(200, scenario.candidates);
  }
  if (url.startsWith('/rest/v1/rpc/therapy_set_therapist_verified')) {
    if (scenario.role !== 'admin') return send(403, { code: '42501', message: 'not_authorized' });
    return send(200, true);
  }
  if (url.startsWith('/rest/v1/rpc/therapy_audit')) {
    if (scenario.role !== 'admin') return send(403, { code: '42501', message: 'not_authorized' });
    return send(200, scenario.audit);
  }
  if (url === '/rest/v1/rpc/therapy_list_messages' || url === '/rest/v1/rpc/therapy_send_message') {
    const args = JSON.parse(calls.at(-1).body);
    if (scenario.denyAppointment) {
      send(400, { code: 'P0001', message: 'appointment_not_found' });
      return;
    }
    if (url === '/rest/v1/rpc/therapy_send_message' && scenario.replayConflict) {
      send(400, { code: 'P0001', message: 'request_conflict' });
      return;
    }
    if (url === '/rest/v1/rpc/therapy_list_messages') {
      send(200, [{ id: scenario.messageId, appointment_id: args.p_appointment_id, sender_id: scenario.userId, body: 'listed', sent_at: '2026-01-01T00:00:00.000Z' }]);
      return;
    }
    send(200, scenario.messageId);
    return;
  }
  return send(404, { code: 'unmocked' });
});

mock.headersTimeout = 3000;
mock.requestTimeout = 3000;
await new Promise((resolve) => mock.listen(0, '127.0.0.1', resolve));
const supabaseOrigin = `http://127.0.0.1:${mock.address().port}`;
const publishableKey = fixtureKey;
const app = await createApp({ supabaseOrigin, publishableKey, webOrigin });
await app.listen(0, '127.0.0.1');
origin = `http://127.0.0.1:${app.getHttpServer().address().port}`;
after(async () => {
  await app.close();
  await new Promise((resolve, reject) => mock.close((err) => err ? reject(err) : resolve()));
});

test('video access routes forward authenticated requests and fail closed', async () => {
  const appointmentId = randomUUID();
  const grantId = randomUUID();
  const expiresAt = '2027-01-01T00:00:00Z';
  const { headers } = signed(randomUUID());
  scenario = { userId: randomUUID(), grants: [{ grant_id: grantId, expires_at: expiresAt }], validGrant: true };
  calls.length = 0;
  let response = await fetch(`${origin}/appointments/${appointmentId}/video-access`, withLimit({ method: 'POST', headers }));
  assert.equal(response.status, 200);
  assert.deepEqual(await response.json(), { grantId, expiresAt });
  assert.deepEqual(JSON.parse(calls.at(-1).body), { p_appointment_id: appointmentId });
  response = await fetch(`${origin}/video-access/${grantId}/validate`, withLimit({ method: 'POST', headers }));
  assert.equal(response.status, 200);
  assert.deepEqual(await response.json(), { valid: true });
  assert.deepEqual(JSON.parse(calls.at(-1).body), { p_grant_id: grantId });
  scenario.denyAppointment = true;
  response = await fetch(`${origin}/video-access/${grantId}/validate`, withLimit({ method: 'POST', headers }));
  assert.equal(response.status, 404);
  scenario.denyAppointment = false;
  scenario.validGrant = false;
  response = await fetch(`${origin}/video-access/${grantId}/validate`, withLimit({ method: 'POST', headers }));
  assert.equal(response.status, 503);
  scenario.grants = [{ grant_id: grantId, expires_at: 'invalid' }];
  response = await fetch(`${origin}/appointments/${appointmentId}/video-access`, withLimit({ method: 'POST', headers }));
  assert.equal(response.status, 503);
  response = await fetch(`${origin}/appointments/not-a-uuid/video-access`, withLimit({ method: 'POST', headers }));
  assert.equal(response.status, 400);
  response = await fetch(`${origin}/video-access/${grantId}/validate`, withLimit({ method: 'POST' }));
  assert.equal(response.status, 401);
});

test('no auth stays local', async () => {
  scenario = {};
  calls.length = 0;
  const res = await fetch(`${origin}/me`, withLimit());
  const text = await res.text();
  assert.equal(res.status, 401, text);
  assert.equal(calls.length, 0);
  const body = JSON.parse(text);
  assert.equal(typeof body.code, 'string');
  assert.ok(body.code.length > 0);
});

test('valid me', async () => {
  const credential = randomUUID();
  scenario = { userId: randomUUID(), role: 'client' };
  calls.length = 0;
  const { headers, suppliedHeader } = signed(credential);
  const res = await fetch(`${origin}/me`, withLimit({ headers }));
  const text = await res.text();
  assert.equal(res.status, 200, text);
  const body = JSON.parse(text);
  assert.equal(body.id, scenario.userId);
  assert.equal(body.role, scenario.role);
  assert.equal(calls.length, 2);
  if (calls.length <= 4) {
    assert.match(calls[0].url, /\/auth\/v1\/user/);
    assert.match(calls[1].url, /therapy_me/);
  }
  assert.equal(calls[0].seen, suppliedHeader);
  assert.equal(calls[0].key, fixtureKey);
  assert.equal(calls[1].seen, suppliedHeader);
  assert.equal(calls[1].key, fixtureKey);
});

test('leap and invalid UTC dates', async () => {
  const therapistId = randomUUID();
  scenario = { userId: randomUUID(), role: 'client' };
  calls.length = 0;
  const { headers } = signed(randomUUID());
  const leap = await fetch(`${origin}/therapists/${therapistId}/availability?date=2024-02-29`, withLimit({ headers }));
  const leapText = await leap.text();
  assert.equal(leap.status, 200, leapText);
  if (calls.length <= 4) {
    assert.ok(calls.some((call) => String(call.url).includes('therapy_availability')));
  }
  const badLeap = await fetch(`${origin}/therapists/${therapistId}/availability?date=2023-02-29`, withLimit({ headers }));
  const badLeapText = await badLeap.text();
  assert.equal(badLeap.status, 400, badLeapText);
  const badLeapBody = JSON.parse(badLeapText);
  assert.equal(typeof badLeapBody.code, 'string');
  const badDay = await fetch(`${origin}/therapists/${therapistId}/availability?date=2024-02-30`, withLimit({ headers }));
  const badDayText = await badDay.text();
  assert.equal(badDay.status, 400, badDayText);
  const badDayBody = JSON.parse(badDayText);
  assert.equal(typeof badDayBody.code, 'string');
});

test('bookings forward ids and conflict', async () => {
  const slotId = randomUUID();
  const requestId = randomUUID();
  const bookId = randomUUID();
  scenario = { userId: randomUUID(), role: 'client', bookId };
  calls.length = 0;
  const { headers } = signed(randomUUID());
  headers.set('idempotency-key', requestId);
  const created = await fetch(`${origin}/appointments`, withLimit({
    method: 'POST',
    headers,
    body: JSON.stringify({ slotId }),
  }));
  const createdText = await created.text();
  assert.equal(created.status, 200, createdText);
  const createdBody = JSON.parse(createdText);
  assert.equal(createdBody.id, bookId);
  const bookCall = calls.find((call) => String(call.url).includes('therapy_book'));
  assert.ok(bookCall);
  const payload = JSON.parse(bookCall.body);
  assert.equal(payload.p_slot_id, slotId);
  assert.equal(payload.p_request_id, requestId);
  scenario = { ...scenario, conflict: true };
  const conflict = await fetch(`${origin}/appointments`, withLimit({
    method: 'POST',
    headers,
    body: JSON.stringify({ slotId }),
  }));
  const conflictText = await conflict.text();
  assert.equal(conflict.status, 409, conflictText);
  const conflictBody = JSON.parse(conflictText);
  assert.equal(conflictBody.code, 'slot_unavailable');
});

test('upstream failure is generic', async () => {
  const upstreamMessage = randomUUID();
  scenario = { userId: randomUUID(), role: 'client', fail: 500, upstreamMessage };
  calls.length = 0;
  const res = await fetch(`${origin}/me`, withLimit({ headers: signed(randomUUID()).headers }));
  const text = await res.text();
  assert.equal(res.status, 503, text);
  assert.equal(text.includes(upstreamMessage), false);
  const body = JSON.parse(text);
  assert.equal(typeof body.code, 'string');
  assert.ok(body.code.length > 0);
});

test('cancel scope then authorized cancel', async () => {
  const bookingId = randomUUID();
  const { headers } = signed(randomUUID());
  scenario = { userId: randomUUID(), role: 'client', bookingId, missing: true };
  calls.length = 0;
  const missing = await fetch(`${origin}/appointments/${bookingId}/cancel`, withLimit({
    method: 'POST',
    headers,
    body: JSON.stringify({ reason: 'Fixture cancellation' }),
  }));
  const missingText = await missing.text();
  assert.equal(missing.status, 404, missingText);
  const missingBody = JSON.parse(missingText);
  assert.equal(missingBody.code, 'appointment_not_found');
  scenario = { userId: randomUUID(), role: 'client', bookingId };
  const cancelled = await fetch(`${origin}/appointments/${bookingId}/cancel`, withLimit({
    method: 'POST',
    headers,
    body: JSON.stringify({ reason: 'Fixture cancellation' }),
  }));
  const cancelledText = await cancelled.text();
  assert.equal(cancelled.status, 200, cancelledText);
  const cancelCall = calls.find((call) => String(call.url).includes('therapy_cancel'));
  assert.ok(cancelCall);
});

test('cors preflight allows idempotency', async () => {
  const res = await fetch(`${origin}/appointments`, withLimit({
    method: 'OPTIONS',
    headers: {
      origin: webOrigin,
      'access-control-request-method': 'POST',
      'access-control-request-headers': 'Idempotency-Key',
    },
  }));
  assert.equal(res.status, 204, await res.text());
  assert.match(res.headers.get('access-control-allow-headers') ?? '', /idempotency-key/i);
});

test('administrator endpoints forward role-gated RPCs', async () => {
  const id = randomUUID();
  const candidates = [{ id, verified: false }];
  const audit = [{ id, action: 'therapy_set_therapist_verified' }];
  scenario = { userId: randomUUID(), candidates, audit };

  scenario.role = 'client';
  const clientAuth = signed(randomUUID());
  const denied = await fetch(`${origin}/admin/therapists`, withLimit({ headers: clientAuth.headers }));
  assert.equal(denied.status, 403);

  scenario.role = 'admin';
  const adminAuth = signed(randomUUID());
  const listed = await fetch(`${origin}/admin/therapists`, withLimit({ headers: adminAuth.headers }));
  assert.equal(listed.status, 200);
  assert.deepEqual(await listed.json(), candidates);

  calls.length = 0;
  const verified = await fetch(`${origin}/admin/therapists/${id}/verification`, withLimit({
    method: 'POST',
    headers: adminAuth.headers,
    body: JSON.stringify({ verified: true }),
  }));
  assert.equal(verified.status, 200);
  assert.deepEqual(await verified.json(), { verified: true });
  const call = calls.find((entry) => String(entry.url ?? '').includes('/rest/v1/rpc/therapy_set_therapist_verified'));
  assert.ok(call);
  const payload = typeof call.body === 'string' ? JSON.parse(call.body) : call.body;
  assert.equal(payload.p_therapist_id, id);
  assert.equal(payload.p_verified, true);

  const audited = await fetch(`${origin}/admin/audit`, withLimit({ headers: adminAuth.headers }));
  assert.equal(audited.status, 200);
  assert.deepEqual(await audited.json(), audit);
});

test('invalid JSON gets a sanitized error', async () => {
  const id = randomUUID();
  const malformed = `{"therapistId":"${id}"`;
  calls.length = 0;
  const auth = signed(randomUUID());
  const res = await fetch(`${origin}/appointments`, withLimit({
    method: 'POST',
    headers: auth.headers,
    body: malformed,
  }));
  assert.equal(res.status, 400);
  const text = await res.text();
  assert.deepEqual(JSON.parse(text), { code: 'invalid_input' });
  assert.equal(text.includes(malformed), false);
  assert.equal(calls.filter((entry) => String(entry.url ?? '').includes('/rest/v1/rpc/')).length, 0);
});

test('GET and POST /appointments/:id/messages forward rpc params', async () => {
  scenario = { userId: randomUUID(), messageId: randomUUID() };
  calls.length = 0;
  const session = signed(scenario.userId);
  const appointmentId = randomUUID();
  const requestId = randomUUID();
  const listed = await fetch(`${origin}/appointments/${appointmentId}/messages?limit=10`, withLimit({ headers: session.headers }));
  assert.equal(listed.status, 200);
  const message = '\u00a0keep\tinterior\u2003';
  const asciiPadding = ' \t\n\v\f\r';
  session.headers.set('idempotency-key', requestId);
  const sent = await fetch(`${origin}/appointments/${appointmentId}/messages`, withLimit({
    method: 'POST',
    headers: session.headers,
    body: JSON.stringify({ body: asciiPadding + message + asciiPadding }),
  }));
  assert.equal(sent.status, 200);
  assert.deepEqual(await sent.json(), { id: scenario.messageId });
  const recorded = calls.filter((call) => call.url.includes('/rest/v1/rpc/therapy_'));
  assert.equal(recorded.length, 2);
  assert.equal(recorded[0].url.includes('/rest/v1/rpc/therapy_list_messages'), true);
  assert.deepEqual(JSON.parse(recorded[0].body), { p_appointment_id: appointmentId, p_limit: 10 });
  assert.equal(recorded[1].url.includes('/rest/v1/rpc/therapy_send_message'), true);
  assert.deepEqual(JSON.parse(recorded[1].body), {
    p_appointment_id: appointmentId,
    p_request_id: requestId,
    p_body: message,
  });
  const defaulted = await fetch(`${origin}/appointments/${appointmentId}/messages`, withLimit({ headers: session.headers }));
  assert.equal(defaulted.status, 200);
  const therapy = calls.filter((call) => call.url.includes('/rest/v1/rpc/therapy_'));
  assert.equal(therapy.length, 3);
  assert.equal(JSON.parse(therapy.at(-1).body).p_limit, 50);
});

test('invalid limit, blank body, and missing idempotency do not forward', async () => {
  scenario = { userId: randomUUID(), messageId: randomUUID() };
  calls.length = 0;
  const session = signed(scenario.userId);
  const appointmentId = randomUUID();
  const before = calls.filter((call) => call.url.includes('/rest/v1/rpc/therapy_')).length;
  for (const query of ['limit=0', 'limit=01', 'limit=101', 'limit=%2050', 'limit=1&limit=2', 'limit=abc']) {
    const response = await fetch(`${origin}/appointments/${appointmentId}/messages?${query}`, withLimit({ headers: session.headers }));
    assert.equal(response.status, 400);
  }
  session.headers.set('idempotency-key', randomUUID());
  const blank = await fetch(`${origin}/appointments/${appointmentId}/messages`, withLimit({
    method: 'POST',
    headers: session.headers,
    body: JSON.stringify({ body: ' \t\n' }),
  }));
  assert.equal(blank.status, 400);
  const missingSession = signed(scenario.userId);
  const missing = await fetch(`${origin}/appointments/${appointmentId}/messages`, withLimit({
    method: 'POST',
    headers: missingSession.headers,
    body: JSON.stringify({ body: 'hello' }),
  }));
  assert.equal(missing.status, 400);
  assert.equal(calls.filter((call) => call.url.includes('/rest/v1/rpc/therapy_')).length, before);
});

test('appointment denial is 404 and replay conflict is 409', async () => {
  scenario = { userId: randomUUID(), messageId: randomUUID() };
  calls.length = 0;
  const session = signed(scenario.userId);
  const appointmentId = randomUUID();
  scenario.denyAppointment = true;
  const denied = await fetch(`${origin}/appointments/${appointmentId}/messages`, withLimit({ headers: session.headers }));
  assert.equal(denied.status, 404);
  assert.deepEqual(await denied.json(), { code: 'appointment_not_found' });
  scenario.denyAppointment = false;
  scenario.replayConflict = true;
  session.headers.set('idempotency-key', randomUUID());
  const conflict = await fetch(`${origin}/appointments/${appointmentId}/messages`, withLimit({
    method: 'POST',
    headers: session.headers,
    body: JSON.stringify({ body: 'hello' }),
  }));
  assert.equal(conflict.status, 409);
  assert.deepEqual(await conflict.json(), { code: 'request_conflict' });
  scenario.replayConflict = false;
  const therapy = calls.filter((call) => call.url.includes('/rest/v1/rpc/therapy_'));
  assert.equal(therapy.length, 2);
  assert.equal(therapy[0].url.includes('/rest/v1/rpc/therapy_list_messages'), true);
  assert.equal(therapy[1].url.includes('/rest/v1/rpc/therapy_send_message'), true);
});
