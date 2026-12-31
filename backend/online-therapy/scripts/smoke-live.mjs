import assert from 'node:assert/strict';
import { randomUUID } from 'node:crypto';

function ok(cond, label) {
  assert.equal(cond, true, label);
}

function isRecord(value) {
  return value !== null && typeof value === 'object' && !Array.isArray(value);
}

function parseOrigin(apiOrigin) {
  ok(typeof apiOrigin === 'string', 'origin');
  const match = /^(https?):\/\/(localhost|127\.0\.0\.1|\[::1\]):(\d{1,5})(\/)?$/.exec(apiOrigin);
  ok(match !== null, 'origin');
  const port = Number(match[3]);
  ok(port >= 1 && port <= 65535, 'origin');
  return `${match[1]}://${match[2]}:${match[3]}`;
}

function assertDay(day) {
  ok(typeof day === 'string' && /^\d{4}-\d{2}-\d{2}$/.test(day), 'day');
  const year = Number(day.slice(0, 4));
  const month = Number(day.slice(5, 7));
  const date = Number(day.slice(8, 10));
  const utc = new Date(Date.UTC(year, month - 1, date));
  ok(utc.getUTCFullYear() === year && utc.getUTCMonth() === month - 1 && utc.getUTCDate() === date, 'day');
}

function sessionHeaders(session) {
  const headers = new Headers();
  headers.set('Authorization', ['Bearer', session].join(' '));
  return headers;
}

async function send(origin, path, session, init = {}) {
  const headers = session ? sessionHeaders(session) : new Headers();
  if (init.json) headers.set('Content-Type', 'application/json');
  if (init.key) headers.set('Idempotency-Key', init.key);
  return fetch(origin + path, {
    method: init.method || 'GET',
    headers,
    body: init.json ? JSON.stringify(init.json) : undefined,
    redirect: 'manual',
    signal: AbortSignal.timeout(10000),
  });
}

async function readJson(res) {
  const text = await res.text();
  try {
    return JSON.parse(text);
  } catch {
    assert.fail('json');
  }
}

async function readMe(origin, session) {
  const res = await send(origin, '/me', session);
  assert.equal(res.status, 200, 'me status');
  const body = await readJson(res);
  ok(isRecord(body) && typeof body.id === 'string' && body.id.length > 0 && body.role === 'client', 'me shape');
  return body.id;
}

async function bookSlot(origin, session, slotId, key) {
  const res = await send(origin, '/appointments', session, { method: 'POST', key, json: { slotId } });
  return { status: res.status, body: await readJson(res) };
}

async function listHas(origin, session, bookingId) {
  const res = await send(origin, '/appointments', session);
  assert.equal(res.status, 200, 'list status');
  const body = await readJson(res);
  ok(Array.isArray(body), 'list shape');
  return body.some((row) => isRecord(row) && row.appointment_id === bookingId);
}

async function cancelBooking(origin, session, bookingId) {
  const res = await send(origin, `/appointments/${encodeURIComponent(bookingId)}/cancel`, session, {
    method: 'POST',
    json: { reason: 'Synthetic test' },
  });
  return { status: res.status, body: await readJson(res) };
}

export async function runBookingSmoke({ apiOrigin, userA, userB, day }) {
  const origin = parseOrigin(apiOrigin);
  assertDay(day);
  ok(typeof userA === 'string' && userA.length > 0 && typeof userB === 'string' && userB.length > 0, 'session');
  ok(userA !== userB, 'session');
  const idA = await readMe(origin, userA);
  const idB = await readMe(origin, userB);
  ok(idA !== idB, 'me distinct');

  const therapistsRes = await send(origin, '/therapists', userA);
  assert.equal(therapistsRes.status, 200, 'therapists status');
  const therapists = await readJson(therapistsRes);
  ok(Array.isArray(therapists), 'therapists shape');
  const therapist = therapists.find((row) => isRecord(row) && row.is_verified === true && typeof row.id === 'string' && row.id.length > 0);
  ok(Boolean(therapist), 'therapist verified');

  const availRes = await send(origin, `/therapists/${encodeURIComponent(therapist.id)}/availability?date=${day}`, userA);
  assert.equal(availRes.status, 200, 'availability status');
  const slots = await readJson(availRes);
  ok(Array.isArray(slots) && slots.length > 0 && isRecord(slots[0]) && typeof slots[0].slot_id === 'string' && slots[0].slot_id.length > 0, 'slot shape');
  const slotId = slots[0].slot_id;

  const availResB = await send(origin, `/therapists/${encodeURIComponent(therapist.id)}/availability?date=${day}`, userB);
  assert.equal(availResB.status, 200, 'availability status');
  const slotsB = await readJson(availResB);
  ok(Array.isArray(slotsB) && slotsB.some((slot) => isRecord(slot) && slot.slot_id === slotId), 'slot shared');

  const keyA = randomUUID();
  const keyB = randomUUID();
  const [bookA, bookB] = await Promise.all([
    bookSlot(origin, userA, slotId, keyA),
    bookSlot(origin, userB, slotId, keyB),
  ]);
  const aWin = bookA.status === 200 && bookB.status === 409;
  const bWin = bookB.status === 200 && bookA.status === 409;
  ok(aWin || bWin, 'race status');
  const winner = aWin ? { session: userA, key: keyA, book: bookA, other: userB } : { session: userB, key: keyB, book: bookB, other: userA };
  const loser = aWin ? bookB : bookA;
  ok(isRecord(loser.body) && loser.body.code === 'slot_unavailable', 'race code');
  ok(isRecord(winner.book.body) && typeof winner.book.body.id === 'string' && winner.book.body.id.length > 0, 'booking shape');
  const bookingId = winner.book.body.id;

  const replay = await bookSlot(origin, winner.session, slotId, winner.key);
  assert.equal(replay.status, 200, 'replay status');
  ok(isRecord(replay.body) && replay.body.id === bookingId, 'replay id');
  ok(await listHas(origin, winner.session, bookingId), 'winner list');
  ok((await listHas(origin, winner.other, bookingId)) === false, 'loser list');

  const foreign = await cancelBooking(origin, winner.other, bookingId);
  assert.equal(foreign.status, 404, 'foreign cancel');
  ok(isRecord(foreign.body) && foreign.body.code === 'appointment_not_found', 'foreign cancel code');
  const owned = await cancelBooking(origin, winner.session, bookingId);
  assert.equal(owned.status, 200, 'winner cancel');

  const fresh = randomUUID();
  const rebook = await bookSlot(origin, winner.other, slotId, fresh);
  assert.equal(rebook.status, 200, 'rebook status');
  ok(isRecord(rebook.body) && typeof rebook.body.id === 'string' && rebook.body.id.length > 0, 'rebook shape');
  ok(rebook.body.id !== bookingId, 'rebook id');
  const rebookCancel = await cancelBooking(origin, winner.other, rebook.body.id);
  assert.equal(rebookCancel.status, 200, 'rebook cancel');

  const anon = await send(origin, '/me', null);
  assert.equal(anon.status, 401, 'anonymous');
  const anonBody = await readJson(anon);
  ok(isRecord(anonBody) && anonBody.code === 'not_authenticated', 'anonymous code');

  return {
    origin: 'loopback',
    day: 'yyyy-mm-dd',
    sessions: 2,
    role: 'client',
    race: 'one_booked',
    conflict: 'slot_unavailable',
    replay: 'same_booking',
    winnerList: 'includes',
    loserList: 'excludes',
    foreignCancel: 'appointment_not_found',
    winnerCancel: 'cancelled',
    rebook: 'cancelled',
    anonymous: 'unauthorized',
  };
}
