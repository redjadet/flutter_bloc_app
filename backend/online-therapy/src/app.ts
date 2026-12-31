import 'reflect-metadata';
import { Module } from '@nestjs/common';
import { NestFactory } from '@nestjs/core';
import { TherapyHttpErrorFilter } from './http-error.filter';
import { TherapyController } from './therapy.controller';
import { SupabaseGateway, THERAPY_SETTINGS } from './supabase';
import type { TherapySettings } from './supabase';

@Module({
  controllers: [TherapyController],
  providers: [SupabaseGateway],
})
class AppModule {}

type HeaderResponse = {
  setHeader(name: string, value: string): unknown;
};

type ExpressApp = {
  use(
    handler: (
      request: unknown,
      response: HeaderResponse,
      next: (error?: unknown) => void,
    ) => void,
  ): void;
};

export async function createApp(settings: TherapySettings) {
  const app = await NestFactory.create(
    {
      module: AppModule,
      providers: [
        {
          provide: THERAPY_SETTINGS,
          useValue: settings,
        },
      ],
    },
    {
      logger: false,
      abortOnError: false,
    },
  );
  app.useGlobalFilters(new TherapyHttpErrorFilter());

  const expressApp = app.getHttpAdapter().getInstance() as ExpressApp;
  expressApp.use((_request, response, next) => {
    response.setHeader('Cache-Control', 'no-store');
    next();
  });

  if (settings.webOrigin) {
    app.enableCors({
      origin: settings.webOrigin,
      methods: ['GET', 'POST', 'OPTIONS'],
      allowedHeaders: ['Authorization', 'Content-Type', 'Idempotency-Key'],
    });
  }

  return app;
}
