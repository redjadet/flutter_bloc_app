'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const crypto = require('node:crypto');
const fs = require('node:fs');
const path = require('node:path');
const { Client } = require('pg');

const socket = process.env.THERAPY_TEST_SOCKET;
if (!socket || !path.isAbsolute(socket)) {
  throw new Error('THERAPY_TEST_SOCKET must be an absolute local unix socket directory');
}

const config = {
  host: socket,
  port: 54789,
  database: 'postgres',
  user: 'postgres',
  ssl: false,
  connectionTimeoutMillis: 5000,
  query_timeout: 5000,
};

const clientA = crypto.randomUUID();
const clientB = crypto.randomUUID();
const therapist = crypto.randomUUID();
const unverified = crypto.randomUUID();
const admin = crypto.randomUUID();
const outsider = crypto.randomUUID();

const slots = {};

async function openConnection() {
  const connection = new Client(config);
  await connection.connect();
  await connection.query("SET statement_timeout TO '5s'");
  return connection;
}

async function withDatabase(work) {
  const connection = await openConnection();
  try {
    return await work(connection);
  } finally {
    await connection.end();
  }
}

async function asRole(role, userId, work) {
  return withDatabase(async (connection) => {
    if (role === 'anon') {
      await connection.query('SET ROLE anon');
    } else {
      await connection.query('SET ROLE authenticated');
    }
    if (userId) {
      await connection.query(
        "SELECT set_config('request.jwt.claim.sub', $1, false)",
        [userId],
      );
    }
    return work(connection);
  });
}

async function book(userId, slotId, requestId) {
  return asRole('authenticated', userId, async (connection) => {
    const result = await connection.query(
      'SELECT public.therapy_book($1::uuid, $2::uuid) AS id',
      [slotId, requestId],
    );
    return result.rows[0].id;
  });
}

async function cancel(userId, appointmentId, reason) {
  return asRole('authenticated', userId, async (connection) => {
    const result = await connection.query(
      'SELECT public.therapy_cancel($1::uuid, $2::text) AS id',
      [appointmentId, reason],
    );
    return result.rows[0].id;
  });
}

async function listAppointments(userId) {
  return asRole('authenticated', userId, async (connection) => {
    const result = await connection.query(
      'SELECT * FROM public.therapy_appointments()',
    );
    return result.rows;
  });
}

async function availability(userId, therapistId, day) {
  return asRole('authenticated', userId, async (connection) => {
    const result = await connection.query(
      'SELECT * FROM public.therapy_availability($1::uuid, $2::date)',
      [therapistId, day],
    );
    return result.rows;
  });
}

async function fails(promise, token) {
  await assert.rejects(promise, (error) => {
    assert.ok(String(error.message).includes(token), String(error.message));
    return true;
  });
}

async function seen(userId, appointmentId) {
  const rows = await listAppointments(userId);
  return rows.some((row) => row.appointment_id === appointmentId);
}

async function hidden(userId, appointmentId) {
  assert.equal(await seen(userId, appointmentId), false);
}

async function utcDay(fixture, slotId) {
  const result = await fixture.query(
    `SELECT (starts_at AT TIME ZONE 'UTC')::date::text AS day
     FROM therapy_private.slots
     WHERE id = $1`,
    [slotId],
  );
  return result.rows[0].day;
}

async function slotIsAvailable(userId, therapistId, slotId, day) {
  const rows = await availability(userId, therapistId, day);
  return rows.some((row) => row.slot_id === slotId);
}

test('online therapy booking', async (t) => {
  const fixture = await openConnection();
  try {
    const guard = await fixture.query(`SELECT
      (SELECT count(*)::int FROM pg_namespace WHERE nspname IN ('auth', 'therapy_private')) AS schemas,
      (SELECT count(*)::int FROM pg_roles WHERE rolname IN ('anon', 'authenticated')) AS roles,
      inet_server_addr() AS addr,
      current_setting('server_version_num') AS ver`);
    assert.equal(guard.rows[0].schemas, 0);
    assert.equal(guard.rows[0].roles, 0);
    assert.equal(guard.rows[0].addr, null);
    assert.ok(
      Number(guard.rows[0].ver) >= 170000 && Number(guard.rows[0].ver) < 180000,
    );

    await fixture.query(`CREATE SCHEMA auth;
      CREATE SCHEMA extensions;
      CREATE TABLE auth.users (id uuid PRIMARY KEY);
      CREATE FUNCTION auth.uid() RETURNS uuid LANGUAGE sql STABLE AS $$ SELECT nullif(current_setting('request.jwt.claim.sub', true), '')::uuid $$;
      CREATE ROLE authenticated NOLOGIN;
      CREATE ROLE anon NOLOGIN;
      GRANT USAGE ON SCHEMA auth TO authenticated, anon;
      GRANT EXECUTE ON FUNCTION auth.uid() TO authenticated, anon;`);
    await fixture.query(
      fs.readFileSync(
        path.join(__dirname, '../migrations/20261227120500_online_therapy_booking.sql'),
        'utf8',
      ),
    );

    for (const migration of ['20261227122000_online_therapy_therapist_directory.sql', '20261227123500_online_therapy_admin_audit.sql']) {
      await fixture.query(fs.readFileSync(path.join(__dirname, '../migrations', migration), 'utf8'));
    }

    const filename = '20261227221700_online_therapy_messaging.sql';
    await fixture.query(fs.readFileSync(path.join(__dirname, '../migrations', filename), 'utf8'));
    await fixture.query(fs.readFileSync(path.join(__dirname, '../migrations/20261228010000_online_therapy_video_access.sql'), 'utf8'));

    for (const userId of [clientA, clientB, therapist, unverified, admin, outsider]) {
      await fixture.query('INSERT INTO auth.users (id) VALUES ($1)', [userId]);
    }
    await fixture.query(
      `INSERT INTO therapy_private.members (user_id, role, verified) VALUES
        ($1, 'client', true),
        ($2, 'client', true),
        ($3, 'therapist', true),
        ($4, 'therapist', false),
        ($5, 'admin', true)`,
      [clientA, clientB, therapist, unverified, admin],
    );

    const addSlot = async (key, therapistId, startHour, endHour) => {
      slots[key] = crypto.randomUUID();
      await fixture.query(
        `INSERT INTO therapy_private.slots (id, therapist_id, starts_at, ends_at)
         VALUES (
           $1,
           $2,
           now() + make_interval(hours => $3),
           now() + make_interval(hours => $4)
         )`,
        [slots[key], therapistId, startHour, endHour],
      );
    };

    await addSlot('past', therapist, -3, -2);
    await addSlot('unverified', unverified, 2, 3);
    await addSlot('race', therapist, 4, 5);
    await addSlot('idem', therapist, 6, 7);
    await addSlot('other', therapist, 8, 9);
    await addSlot('access', therapist, 10, 11);
    await addSlot('rebook', therapist, 12, 13);
    await addSlot('rollback', therapist, 14, 15);
    await addSlot('retry', therapist, 16, 17);
    await addSlot('free', therapist, 18, 19);

    const freeDay = await utcDay(fixture, slots.free);

    const activeCount = async () => {
      const result = await fixture.query(
        `SELECT count(*)::int AS total
         FROM therapy_private.appointments
         WHERE cancelled_at IS NULL`,
      );
      return result.rows[0].total;
    };

    const reasonOf = async (appointmentId) => {
      const result = await fixture.query(
        `SELECT cancel_reason, cancelled_at
         FROM therapy_private.appointments
         WHERE id = $1`,
        [appointmentId],
      );
      return result.rows[0];
    };

    await t.test('deny direct table access and anon rpc', async () => {
      await fails(
        asRole('authenticated', clientA, (connection) =>
          connection.query('SELECT * FROM therapy_private.slots'),
        ),
        'permission denied',
      );
      await fails(
        asRole('authenticated', clientA, (connection) =>
          connection.query('SELECT * FROM therapy_private.appointments'),
        ),
        'permission denied',
      );
      await fails(
        asRole('anon', null, (connection) =>
          connection.query(
            'SELECT public.therapy_book($1::uuid, $2::uuid)',
            [slots.free, crypto.randomUUID()],
          ),
        ),
        'permission denied',
      );
      await fails(
        asRole('anon', null, (connection) =>
          connection.query('SELECT * FROM public.therapy_appointments()'),
        ),
        'permission denied',
      );
    });

    await t.test('authorization and unavailable slots', async () => {
      await fails(book(outsider, slots.free, crypto.randomUUID()), 'not_authorized');
      await fails(book(therapist, slots.free, crypto.randomUUID()), 'not_authorized');
      await fails(book(clientA, slots.unverified, crypto.randomUUID()), 'slot_unavailable');
      await fails(book(clientA, slots.past, crypto.randomUUID()), 'slot_unavailable');
      assert.equal(
        await slotIsAvailable(clientA, therapist, slots.free, freeDay),
        true,
      );
    });

    await t.test('overlap constraint', async () => {
      await assert.rejects(
        fixture.query(
          `INSERT INTO therapy_private.slots (id, therapist_id, starts_at, ends_at)
           SELECT
             $1,
             therapist_id,
             starts_at + interval '15 minutes',
             ends_at + interval '15 minutes'
           FROM therapy_private.slots
           WHERE id = $2`,
          [crypto.randomUUID(), slots.free],
        ),
        (error) => {
          assert.equal(error.code, '23P01');
          return true;
        },
      );
    });

    await t.test('concurrent clients one winner', async () => {
      const settled = await Promise.allSettled([
        book(clientA, slots.race, crypto.randomUUID()),
        book(clientB, slots.race, crypto.randomUUID()),
      ]);
      const winners = settled.filter((result) => result.status === 'fulfilled');
      const losers = settled.filter((result) => result.status === 'rejected');
      assert.equal(winners.length, 1);
      assert.equal(losers.length, 1);
      assert.ok(
        String(losers[0].reason.message).includes('slot_unavailable'),
        String(losers[0].reason.message),
      );
      const active = await fixture.query(
        `SELECT count(*)::int AS total
         FROM therapy_private.appointments
         WHERE slot_id = $1
           AND cancelled_at IS NULL`,
        [slots.race],
      );
      assert.equal(active.rows[0].total, 1);
    });

    await t.test('idempotent replay and request conflict', async () => {
      const requestId = crypto.randomUUID();
      const appointmentId = await book(clientA, slots.idem, requestId);
      assert.equal(await book(clientA, slots.idem, requestId), appointmentId);
      await fails(book(clientA, slots.other, requestId), 'request_conflict');
      assert.equal(await cancel(clientA, appointmentId, 'changed plans'), appointmentId);
      assert.equal(await book(clientA, slots.idem, requestId), appointmentId);
      assert.equal((await reasonOf(appointmentId)).cancel_reason, 'changed plans');
    });

    await t.test('appointment visibility and cancel authorization', async () => {
      const appointmentId = await book(clientA, slots.access, crypto.randomUUID());
      assert.equal(await seen(clientA, appointmentId), true);
      assert.equal(await seen(therapist, appointmentId), true);
      assert.equal(await seen(admin, appointmentId), true);
      await hidden(clientB, appointmentId);
      await hidden(unverified, appointmentId);
      await fails(cancel(clientB, appointmentId, 'nope'), 'appointment_not_found');
      await fails(cancel(unverified, appointmentId, 'nope'), 'appointment_not_found');
      await fails(cancel(clientA, appointmentId, '   '), 'invalid_reason');
      await fails(cancel(clientA, appointmentId, ''), 'invalid_reason');
      await fails(cancel(clientA, appointmentId, '\t\n\t'), 'invalid_reason');
      await fails(cancel(clientA, appointmentId, 'x'.repeat(257)), 'invalid_reason');
      assert.equal(await cancel(clientA, appointmentId, 'v first v'), appointmentId);
      assert.equal(await cancel(clientA, appointmentId, 'second'), appointmentId);
      assert.equal((await reasonOf(appointmentId)).cancel_reason, 'v first v');
    });

    await t.test('admin cancellation releases access slot', async () => {
      const accessDay = await utcDay(fixture, slots.access);
      const appointmentId = await book(clientB, slots.access, crypto.randomUUID());
      assert.equal(
        await slotIsAvailable(clientA, therapist, slots.access, accessDay),
        false,
      );
      assert.equal(await cancel(admin, appointmentId, 'v admin release v'), appointmentId);
      assert.equal((await reasonOf(appointmentId)).cancel_reason, 'v admin release v');
      assert.equal(
        await slotIsAvailable(clientA, therapist, slots.access, accessDay),
        true,
      );
    });

    await t.test('rebook then old cancel replay', async () => {
      const firstId = await book(clientA, slots.rebook, crypto.randomUUID());
      assert.equal(await cancel(therapist, firstId, 'therapist release'), firstId);
      const secondId = await book(clientB, slots.rebook, crypto.randomUUID());
      assert.notEqual(secondId, firstId);
      assert.equal(await cancel(clientA, firstId, 'replay'), firstId);
      const kept = await reasonOf(secondId);
      assert.equal(kept.cancelled_at, null);
      const active = await fixture.query(
        `SELECT count(*)::int AS total
         FROM therapy_private.appointments
         WHERE slot_id = $1
           AND cancelled_at IS NULL`,
        [slots.rebook],
      );
      assert.equal(active.rows[0].total, 1);
    });

    await t.test('rollback then retry', async () => {
      const requestId = crypto.randomUUID();
      await asRole('authenticated', clientA, async (connection) => {
        await connection.query('BEGIN');
        const booked = await connection.query(
          'SELECT public.therapy_book($1::uuid, $2::uuid) AS id',
          [slots.rollback, requestId],
        );
        assert.ok(booked.rows[0].id);
        await connection.query('ROLLBACK');
      });
      const rolledBack = await fixture.query(
        `SELECT count(*)::int AS total
         FROM therapy_private.appointments
         WHERE slot_id = $1`,
        [slots.rollback],
      );
      assert.equal(rolledBack.rows[0].total, 0);
      const appointmentId = await book(clientA, slots.rollback, requestId);
      assert.equal(await book(clientA, slots.rollback, requestId), appointmentId);
    });

    await t.test('same actor concurrent retries', async () => {
      const requestId = crypto.randomUUID();
      const [leftId, rightId] = await Promise.all([
        book(clientA, slots.retry, requestId),
        book(clientA, slots.retry, requestId),
      ]);
      assert.equal(leftId, rightId);
      const stored = await fixture.query(
        `SELECT count(*)::int AS total
         FROM therapy_private.appointments
         WHERE request_id = $1`,
        [requestId],
      );
      assert.equal(stored.rows[0].total, 1);
    });

    await t.test('role change hides original booking', async () => {
      const booked = await fixture.query(
        `SELECT id
         FROM therapy_private.appointments
         WHERE slot_id = $1
           AND cancelled_at IS NULL`,
        [slots.retry],
      );
      const appointmentId = booked.rows[0].id;
      await fixture.query(
        `UPDATE therapy_private.members
         SET role = $2
         WHERE user_id = $1`,
        [clientA, 'therapist'],
      );
      try {
        await hidden(clientA, appointmentId);
        await fails(
          cancel(clientA, appointmentId, 'role change'),
          'appointment_not_found',
        );
      } finally {
        await fixture.query(
          `UPDATE therapy_private.members
           SET role = $2
           WHERE user_id = $1`,
          [clientA, 'client'],
        );
      }
    });

    await t.test('active appointment count', async () => {
      assert.equal(await activeCount(), 4);
      assert.equal(
        await slotIsAvailable(clientA, therapist, slots.free, freeDay),
        true,
      );
    });

    await fixture.query(
      'insert into therapy_private.therapist_profiles (user_id, title) values ($1, $2), ($3, $4)',
      [therapist, 'Verified Therapist', unverified, 'Unverified Therapist']
    );

    await t.test('directory/role', async () => {
      const me = await asRole('authenticated', clientA, (connection) =>
        connection.query('select id, role from public.therapy_me()')
      );
      assert.deepEqual(me.rows, [{ id: clientA, role: 'client' }]);

      await fails(
        asRole('anon', null, (connection) => connection.query('select id, role from public.therapy_me()')),
        'permission denied'
      );
      await fails(
        asRole('authenticated', outsider, (connection) => connection.query('select id, role from public.therapy_me()')),
        'not_authorized'
      );

      const directoryBefore = await asRole('authenticated', clientA, (connection) =>
        connection.query('select id from public.therapy_therapists()')
      );
      assert.equal(directoryBefore.rows.some((row) => row.id === therapist), true);
      assert.equal(directoryBefore.rows.some((row) => row.id === unverified), false);
    });

    await t.test('admin verification', async () => {
      const candidates = await asRole('authenticated', admin, (connection) =>
        connection.query('select id from public.therapy_verification_candidates()')
      );
      assert.equal(candidates.rows.some((row) => row.id === therapist), true);
      assert.equal(candidates.rows.some((row) => row.id === unverified), true);

      await fails(
        asRole('authenticated', clientA, (connection) =>
          connection.query('select public.therapy_set_therapist_verified($1, true)', [unverified])
        ),
        'not_authorized'
      );
      await fails(
        asRole('authenticated', clientA, (connection) =>
          connection.query('select * from public.therapy_audit()')
        ),
        'not_authorized'
      );

      await asRole('authenticated', admin, (connection) =>
        connection.query('select public.therapy_set_therapist_verified($1, true)', [unverified])
      );
      await asRole('authenticated', admin, (connection) =>
        connection.query('select public.therapy_set_therapist_verified($1, true)', [unverified])
      );

      const directoryAfter = await asRole('authenticated', clientA, (connection) =>
        connection.query('select id from public.therapy_therapists()')
      );
      assert.equal(directoryAfter.rows.some((row) => row.id === therapist), true);
      assert.equal(directoryAfter.rows.some((row) => row.id === unverified), true);
    });

    await t.test('audit', async () => {
      const readAudit = () =>
        asRole('authenticated', admin, (connection) =>
          connection.query('select * from public.therapy_audit()')
        );
      const auditKeys = ['actor_id', 'appointment_id', 'event_kind', 'id', 'occurred_at', 'therapist_id', 'verified'];

      const auditAfterVerify = await readAudit();
      const verificationRows = auditAfterVerify.rows.filter(
        (row) => row.therapist_id === unverified && row.event_kind === 'therapist_verification_changed'
      );
      assert.equal(verificationRows.length, 1);
      assert.equal(verificationRows[0].actor_id, admin);
      assert.equal(verificationRows[0].therapist_id, unverified);
      assert.equal(verificationRows[0].event_kind, 'therapist_verification_changed');
      assert.deepEqual(Object.keys(verificationRows[0]).sort(), auditKeys);
      assert.equal(Object.prototype.hasOwnProperty.call(verificationRows[0], 'cancel_reason'), false);

      const appointmentId = await book(clientA, slots.free, crypto.randomUUID());
      await cancel(clientA, appointmentId, 'schedule change');
      await cancel(clientA, appointmentId, 'schedule change');

      const auditAfterBooking = await readAudit();
      const bookingRows = auditAfterBooking.rows.filter((row) => row.appointment_id === appointmentId);
      const created = bookingRows.filter((row) => row.event_kind === 'booking_created');
      const cancelled = bookingRows.filter((row) => row.event_kind === 'booking_cancelled');
      assert.equal(created.length, 1);
      assert.equal(cancelled.length, 1);
      assert.equal(created[0].actor_id, clientA);
      assert.equal(cancelled[0].actor_id, clientA);
      assert.equal(created[0].appointment_id, appointmentId);
      assert.equal(cancelled[0].appointment_id, appointmentId);
      assert.equal(created[0].event_kind, 'booking_created');
      assert.equal(cancelled[0].event_kind, 'booking_cancelled');
      for (const row of auditAfterBooking.rows) {
        assert.deepEqual(Object.keys(row).sort(), auditKeys);
        assert.equal(Object.prototype.hasOwnProperty.call(row, 'cancel_reason'), false);
      }

      await fails(
        asRole('authenticated', clientA, (connection) =>
          connection.query('select * from therapy_private.audit_events')
        ),
        'permission denied'
      );
    });

    await t.test('therapy messaging authorization, replay, and cancel lock', async () => {
      const slotId = crypto.randomUUID();
      await fixture.query(
        "insert into therapy_private.slots (id, therapist_id, starts_at, ends_at) values ($1, $2, now() + interval '72 hours' + interval '41 hours', now() + interval '72 hours' + interval '42 hours')",
        [slotId, therapist]
      );
      const appointmentId = await book(clientA, slotId, crypto.randomUUID());
      const clientRequest = crypto.randomUUID();
      const clientSend = await asRole('authenticated', clientA, (connection) => connection.query(
        'select public.therapy_send_message($1::uuid, $2::uuid, $3::text) as id',
        [appointmentId, clientRequest, 'hello client']
      ));
      const clientMessageId = clientSend.rows[0].id;
      const replay = await asRole('authenticated', clientA, (connection) => connection.query(
        'select public.therapy_send_message($1::uuid, $2::uuid, $3::text) as id',
        [appointmentId, clientRequest, '  hello client  ']
      ));
      assert.equal(replay.rows[0].id, clientMessageId);
      await fails(asRole('authenticated', clientA, (connection) => connection.query(
        'select public.therapy_send_message($1::uuid, $2::uuid, $3::text) as id',
        [appointmentId, clientRequest, 'hello changed']
      )), 'request_conflict');
      const therapistSend = await asRole('authenticated', therapist, (connection) => connection.query(
        'select public.therapy_send_message($1::uuid, $2::uuid, $3::text) as id',
        [appointmentId, crypto.randomUUID(), 'hello therapist']
      ));
      const clientList = await asRole('authenticated', clientA, (connection) => connection.query(
        'select id, appointment_id, sender_id, body, sent_at from public.therapy_list_messages($1::uuid, $2::int)',
        [appointmentId, 50]
      ));
      const therapistList = await asRole('authenticated', therapist, (connection) => connection.query(
        'select id, appointment_id, sender_id, body, sent_at from public.therapy_list_messages($1::uuid)',
        [appointmentId]
      ));
      assert.equal(clientList.rows[0].id, therapistSend.rows[0].id);
      assert.equal(clientList.rows[0].sender_id, therapist);
      assert.equal(clientList.rows[1].id, clientMessageId);
      assert.equal(clientList.rows[1].sender_id, clientA);
      assert.equal(therapistList.rowCount, 2);
      const stored = await fixture.query(
        'select id, sender_id from therapy_private.appointment_messages where appointment_id = $1 order by sent_at desc, id desc',
        [appointmentId]
      );
      assert.equal(stored.rows[0].sender_id, therapist);
      assert.equal(stored.rows[1].sender_id, clientA);
      for (const actor of [clientB, admin, unverified]) {
        await fails(asRole('authenticated', actor, (connection) => connection.query(
          'select * from public.therapy_list_messages($1::uuid)', [appointmentId]
        )), 'appointment_not_found');
        await fails(asRole('authenticated', actor, (connection) => connection.query(
          'select public.therapy_send_message($1::uuid, $2::uuid, $3::text)',
          [appointmentId, crypto.randomUUID(), 'nope']
        )), 'appointment_not_found');
      }
      await fails(asRole('authenticated', outsider, (connection) => connection.query(
        'select * from public.therapy_list_messages($1::uuid)', [appointmentId]
      )), 'not_authorized');
      await fails(asRole('authenticated', outsider, (connection) => connection.query(
        'select public.therapy_send_message($1::uuid, $2::uuid, $3::text)',
        [appointmentId, crypto.randomUUID(), 'nope']
      )), 'not_authorized');
      await fails(asRole('anon', null, (connection) => connection.query(
        'select * from public.therapy_list_messages($1::uuid)', [appointmentId]
      )), 'permission denied');
      await fails(asRole('anon', null, (connection) => connection.query(
        'select public.therapy_send_message($1::uuid, $2::uuid, $3::text)',
        [appointmentId, crypto.randomUUID(), 'nope']
      )), 'permission denied');
      await fails(asRole('authenticated', clientA, (connection) => connection.query(
        'select id from therapy_private.appointment_messages'
      )), 'permission denied');
      await fails(asRole('authenticated', clientA, (connection) => connection.query(
        'select public.therapy_send_message($1::uuid, $2::uuid, $3::text)',
        [appointmentId, crypto.randomUUID(), '   ']
      )), 'invalid_input');
      await fails(asRole('authenticated', clientA, (connection) => connection.query(
        'select public.therapy_send_message($1::uuid, $2::uuid, $3::text)',
        [appointmentId, crypto.randomUUID(), 'x'.repeat(2001)]
      )), 'invalid_input');
      await fails(asRole('authenticated', clientA, (connection) => connection.query(
        'select * from public.therapy_list_messages($1::uuid, $2::int)',
        [appointmentId, 0]
      )), 'invalid_input');
      await asRole('authenticated', admin, async (connection) => {
        await connection.query('begin');
        const locker = await connection.query('select pg_backend_pid() as pid');
        await connection.query('select public.therapy_cancel($1::uuid, $2::text)', [appointmentId, 'concurrency']);
        let settled = false;
        const pending = asRole('authenticated', clientA, (clientConnection) => clientConnection.query(
          'select public.therapy_send_message($1::uuid, $2::uuid, $3::text)',
          [appointmentId, crypto.randomUUID(), 'blocked send']
        ));
        pending.then(() => { settled = true; }, () => { settled = true; });
        let blocked = false;
        for (let attempt = 0; attempt < 40 && !blocked; attempt += 1) {
          const waiting = await fixture.query(
            'select pid from pg_stat_activity where $1::int = any(pg_blocking_pids(pid))',
            [locker.rows[0].pid]
          );
          blocked = waiting.rowCount > 0;
          if (!blocked) await fixture.query('select pg_sleep(0.01)');
        }
        assert.equal(blocked, true);
        assert.equal(settled, false);
        await connection.query('commit');
        await fails(pending, 'appointment_not_found');
      });
      const blockedRows = await fixture.query(
        'select id from therapy_private.appointment_messages where appointment_id = $1 and body = $2',
        [appointmentId, 'blocked send']
      );
      assert.equal(blockedRows.rowCount, 0);
      await fails(asRole('authenticated', clientA, (connection) => connection.query(
        'select public.therapy_send_message($1::uuid, $2::uuid, $3::text) as id',
        [appointmentId, clientRequest, 'hello client']
      )), 'appointment_not_found');
      await fails(asRole('authenticated', therapist, (connection) => connection.query(
        'select * from public.therapy_list_messages($1::uuid)', [appointmentId]
      )), 'appointment_not_found');
      const appointmentB = await book(clientB, slotId, crypto.randomUUID());
      const freshClient = await asRole('authenticated', clientB, (connection) => connection.query(
        'select * from public.therapy_list_messages($1::uuid)', [appointmentB]
      ));
      const freshTherapist = await asRole('authenticated', therapist, (connection) => connection.query(
        'select * from public.therapy_list_messages($1::uuid)', [appointmentB]
      ));
      assert.equal(freshClient.rowCount, 0);
      assert.equal(freshTherapist.rowCount, 0);
    });
    await t.test('video grants require a current appointment participant and expire', async () => {
      const slotId = crypto.randomUUID();
      await fixture.query(
        `INSERT INTO therapy_private.slots (id, therapist_id, starts_at, ends_at)
         VALUES ($1, $2, now() + interval '20 hours', now() + interval '21 hours')`,
        [slotId, therapist],
      );
      const appointmentId = await book(clientA, slotId, crypto.randomUUID());
      const issue = (userId) => asRole('authenticated', userId, (connection) => connection.query(
        'SELECT * FROM public.therapy_issue_video_access($1::uuid)', [appointmentId],
      ));
      const validate = (userId, grantId) => asRole('authenticated', userId, (connection) => connection.query(
        'SELECT public.therapy_validate_video_access($1::uuid) AS valid', [grantId],
      ));
      const clientGrant = (await issue(clientA)).rows[0];
      const therapistGrant = (await issue(therapist)).rows[0];
      assert.equal((await issue(clientA)).rows[0].grant_id, clientGrant.grant_id);
      const retries = await Promise.all([issue(clientA), issue(clientA)]);
      for (const retry of retries) assert.equal(retry.rows[0].grant_id, clientGrant.grant_id);
      const grants = await fixture.query(
        'SELECT count(*)::int AS count FROM therapy_private.video_access_grants WHERE appointment_id = $1 AND participant_id = $2',
        [appointmentId, clientA],
      );
      assert.equal(grants.rows[0].count, 1);
      assert.ok(clientGrant.expires_at.getTime() > Date.now());
      assert.ok(clientGrant.expires_at.getTime() <= Date.now() + 300000);
      assert.equal((await validate(clientA, clientGrant.grant_id)).rows[0].valid, true);
      assert.equal((await validate(therapist, therapistGrant.grant_id)).rows[0].valid, true);
      for (const query of [
        ['SELECT * FROM public.therapy_issue_video_access($1::uuid)', appointmentId],
        ['SELECT public.therapy_validate_video_access($1::uuid)', clientGrant.grant_id],
      ]) {
        await asRole('authenticated', clientA, async (connection) => {
          await connection.query('BEGIN');
          const locker = await connection.query('SELECT pg_backend_pid() AS pid');
          await connection.query(query[0], [query[1]]);
          const pending = withDatabase((other) => other.query(
            'UPDATE therapy_private.slots SET ends_at = ends_at WHERE id = $1', [slotId],
          ));
          let blocked = false;
          for (let attempt = 0; attempt < 40 && !blocked; attempt += 1) {
            const waiting = await fixture.query(
              'SELECT pid FROM pg_stat_activity WHERE $1::int = ANY(pg_blocking_pids(pid))',
              [locker.rows[0].pid],
            );
            blocked = waiting.rowCount > 0;
            if (!blocked) await fixture.query('SELECT pg_sleep(0.01)');
          }
          assert.equal(blocked, true);
          await connection.query('COMMIT');
          assert.equal((await pending).rowCount, 1);
        });
      }
      for (const userId of [clientB, admin, unverified]) {
        await fails(issue(userId), 'appointment_not_found');
        await fails(validate(userId, clientGrant.grant_id), 'appointment_not_found');
      }
      await fails(validate(therapist, clientGrant.grant_id), 'appointment_not_found');
      await fails(asRole('anon', null, (connection) => connection.query(
        'SELECT * FROM public.therapy_issue_video_access($1::uuid)', [appointmentId],
      )), 'permission denied');
      await fails(asRole('authenticated', clientA, (connection) => connection.query(
        'SELECT * FROM therapy_private.video_access_grants',
      )), 'permission denied');
      await fixture.query(
        `UPDATE therapy_private.slots SET starts_at = now() - interval '30 minutes',
          ends_at = now() + interval '1 minute' WHERE id = $1`, [slotId],
      );
      await fixture.query('UPDATE therapy_private.video_access_grants SET expires_at = now() WHERE id = $1', [clientGrant.grant_id]);
      const cappedGrant = (await issue(clientA)).rows[0];
      assert.notEqual(cappedGrant.grant_id, clientGrant.grant_id);
      await fails(validate(clientA, clientGrant.grant_id), 'appointment_not_found');
      const slotEnd = (await fixture.query('SELECT ends_at FROM therapy_private.slots WHERE id = $1', [slotId])).rows[0].ends_at;
      assert.equal(cappedGrant.expires_at.getTime(), slotEnd.getTime());
      await fixture.query(
        `UPDATE therapy_private.slots SET starts_at = now() - interval '1 hour',
          ends_at = now() - interval '30 minutes' WHERE id = $1`, [slotId],
      );
      await fails(issue(clientA), 'appointment_not_found');
      await fails(validate(clientA, cappedGrant.grant_id), 'appointment_not_found');
      await fixture.query(
        `UPDATE therapy_private.slots SET starts_at = now() + interval '20 hours',
          ends_at = now() + interval '21 hours' WHERE id = $1`, [slotId],
      );
      await fixture.query("UPDATE therapy_private.members SET role = 'admin' WHERE user_id = $1", [clientA]);
      await fails(validate(clientA, cappedGrant.grant_id), 'appointment_not_found');
      await fixture.query("UPDATE therapy_private.members SET role = 'client' WHERE user_id = $1", [clientA]);
      const waitingGrant = (await issue(clientA)).rows[0];
      await fixture.query("UPDATE therapy_private.video_access_grants SET expires_at = clock_timestamp() + interval '1 second' WHERE id = $1", [waitingGrant.grant_id]);
      await fixture.query('BEGIN');
      const locker = await fixture.query('SELECT pg_backend_pid() AS pid');
      await fixture.query('SELECT id FROM therapy_private.appointments WHERE id = $1 FOR UPDATE', [appointmentId]);
      const pendingExpiry = validate(clientA, waitingGrant.grant_id);
      let expiryBlocked = false;
      for (let attempt = 0; attempt < 40 && !expiryBlocked; attempt += 1) {
        await fixture.query('SELECT pg_stat_clear_snapshot()');
        const waiting = await fixture.query(
          'SELECT pid FROM pg_stat_activity WHERE $1::int = ANY(pg_blocking_pids(pid))',
          [locker.rows[0].pid],
        );
        expiryBlocked = waiting.rowCount > 0;
        if (!expiryBlocked) await fixture.query('SELECT pg_sleep(0.01)');
      }
      assert.equal(expiryBlocked, true);
      await fixture.query('SELECT pg_sleep(1.1)');
      await fixture.query('COMMIT');
      await fails(pendingExpiry, 'appointment_not_found');
      await fixture.query('UPDATE therapy_private.video_access_grants SET expires_at = now() WHERE id = $1', [clientGrant.grant_id]);
      await fails(validate(clientA, clientGrant.grant_id), 'appointment_not_found');
      await asRole('authenticated', admin, async (connection) => {
        await connection.query('BEGIN');
        const locker = await connection.query('SELECT pg_backend_pid() AS pid');
        await connection.query('SELECT public.therapy_cancel($1::uuid, $2::text)', [appointmentId, 'cancelled']);
        const pendingIssue = issue(clientA);
        let blocked = 0;
        for (let attempt = 0; attempt < 40 && blocked < 1; attempt += 1) {
          const waiting = await fixture.query(
            'SELECT pid FROM pg_stat_activity WHERE $1::int = ANY(pg_blocking_pids(pid))',
            [locker.rows[0].pid],
          );
          blocked = waiting.rowCount;
          if (blocked < 1) await fixture.query('SELECT pg_sleep(0.01)');
        }
        assert.equal(blocked, 1);
        await connection.query('ROLLBACK');
        assert.equal((await pendingIssue).rowCount, 1);
        await connection.query('BEGIN');
        await connection.query('SELECT public.therapy_cancel($1::uuid, $2::text)', [appointmentId, 'cancelled']);
        const pendingValidation = validate(therapist, therapistGrant.grant_id);
        blocked = 0;
        for (let attempt = 0; attempt < 40 && blocked < 1; attempt += 1) {
          const waiting = await fixture.query(
            'SELECT pid FROM pg_stat_activity WHERE $1::int = ANY(pg_blocking_pids(pid))',
            [locker.rows[0].pid],
          );
          blocked = waiting.rowCount;
          if (blocked < 1) await fixture.query('SELECT pg_sleep(0.01)');
        }
        assert.equal(blocked, 1);
        await connection.query('COMMIT');
        await fails(pendingValidation, 'appointment_not_found');
      });
      await fails(issue(clientA), 'appointment_not_found');
      await fails(validate(therapist, therapistGrant.grant_id), 'appointment_not_found');
      const otherSlot = crypto.randomUUID();
      await fixture.query(
        `INSERT INTO therapy_private.slots (id, therapist_id, starts_at, ends_at)
         VALUES ($1, $2, now() + interval '22 hours', now() + interval '23 hours')`,
        [otherSlot, therapist],
      );
      const otherAppointment = await book(clientA, otherSlot, crypto.randomUUID());
      await asRole('authenticated', admin, async (connection) => {
        await connection.query('BEGIN');
        const locker = await connection.query('SELECT pg_backend_pid() AS pid');
        await connection.query('SELECT public.therapy_cancel($1::uuid, $2::text)', [otherAppointment, 'cancelled']);
        const pending = asRole('authenticated', clientA, (clientConnection) => clientConnection.query(
          'SELECT * FROM public.therapy_issue_video_access($1::uuid)', [otherAppointment],
        ));
        let blocked = false;
        for (let attempt = 0; attempt < 40 && !blocked; attempt += 1) {
          const waiting = await fixture.query(
            'SELECT pid FROM pg_stat_activity WHERE $1::int = ANY(pg_blocking_pids(pid))',
            [locker.rows[0].pid],
          );
          blocked = waiting.rowCount > 0;
          if (!blocked) await fixture.query('SELECT pg_sleep(0.01)');
        }
        assert.equal(blocked, true);
        await connection.query('COMMIT');
        await fails(pending, 'appointment_not_found');
      });
    });
  } finally {
    await fixture.end();
  }
});
