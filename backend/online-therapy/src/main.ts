import 'reflect-metadata';
import { createApp } from './app';
import type { TherapySettings } from './supabase';

const LOOPBACK_HOSTS = new Set(['localhost', '127.0.0.1', '[::1]', '::1']);
const PUBLISHABLE_KEY = /^sb_publishable_[A-Za-z0-9_-]+$/;

function fail(): never {
  throw new Error('invalid configuration');
}

function readRequired(name: string): string {
  const value = process.env[name];
  if (typeof value !== 'string' || value.trim() === '') {
    fail();
  }
  return value.trim();
}

function parseExactOrigin(raw: string): string {
  if (raw.includes('?') || raw.includes('#')) {
    fail();
  }

  let parsed: URL;
  try {
    parsed = new URL(raw);
  } catch {
    fail();
  }

  if (parsed.username !== '' || parsed.password !== '') {
    fail();
  }
  if (parsed.pathname !== '/' && parsed.pathname !== '') {
    fail();
  }

  const host = parsed.hostname.toLowerCase();
  const loopback = LOOPBACK_HOSTS.has(host);
  if (parsed.protocol === 'http:') {
    if (!loopback) {
      fail();
    }
  } else if (parsed.protocol !== 'https:') {
    fail();
  }

  if (parsed.origin === 'null') {
    fail();
  }
  return parsed.origin;
}

function readPort(): number {
  const raw = process.env.PORT;
  if (raw === undefined || raw.trim() === '') {
    return 3001;
  }

  const text = raw.trim();
  if (!/^[0-9]+$/.test(text)) {
    fail();
  }

  const port = Number(text);
  if (!Number.isInteger(port) || port < 1 || port > 65535) {
    fail();
  }
  return port;
}

function readHost(): string {
  const raw = process.env.HOST;
  if (raw === undefined || raw.trim() === '') {
    return '127.0.0.1';
  }
  return raw.trim();
}

function readSettings(): TherapySettings {
  const supabaseOrigin = parseExactOrigin(readRequired('SUPABASE_URL'));
  const publishableKey = readRequired('SUPABASE_PUBLISHABLE_KEY');
  if (!PUBLISHABLE_KEY.test(publishableKey)) {
    fail();
  }

  const settings: TherapySettings = {
    supabaseOrigin,
    publishableKey,
  };

  const webRaw = process.env.THERAPY_WEB_ORIGIN;
  if (webRaw !== undefined && webRaw.trim() !== '') {
    settings.webOrigin = parseExactOrigin(webRaw.trim());
  }
  return settings;
}

async function bootstrap(): Promise<void> {
  const settings = readSettings();
  const port = readPort();
  const host = readHost();
  const app = await createApp(settings);
  await app.listen(port, host);
}

bootstrap().catch(() => {
  console.error('Startup failed');
  process.exitCode = 1;
});
