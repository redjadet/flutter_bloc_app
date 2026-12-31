import 'dart:async';

import 'package:auth/auth.dart' show AuthUser, RemoteBackendAuthPort;
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc_app/app/config/backend_availability.dart';
import 'package:flutter_bloc_app/app/http/app_dio.dart';
import 'package:flutter_bloc_app/app/router/app_routes.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/data/connected_therapy_admin_api_repository.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/data/connected_therapy_api.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/data/connected_therapy_call_api_repository.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/data/connected_therapy_messaging_api_repository.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/data/connected_therapy_repositories.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/presentation/connected_therapy_page.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show Supabase;
import 'package:uuid/uuid.dart';

const String _therapyApiOrigin = String.fromEnvironment('THERAPY_API_ORIGIN');

WidgetBuilder createConnectedTherapyBuilder(RemoteBackendAuthPort auth) {
  final Uri? origin = ConnectedTherapyApi.validatedOrigin(_therapyApiOrigin);
  Stream<AuthUser?>? authChanges;

  ({String userId, String accessToken})? readSession() {
    if (origin == null || !auth.isConfigured) {
      return null;
    }
    final String? accountId = auth.currentUser?.id;
    final session = Supabase.instance.client.auth.currentSession;
    if (accountId == null || session == null || accountId != session.user.id) {
      return null;
    }
    return (userId: session.user.id, accessToken: session.accessToken);
  }

  return (BuildContext context) {
    return ListenableBuilder(
      listenable: BackendAvailabilityUpdates.instance,
      builder: (context, child) {
        final bool isConfigured = origin != null && auth.isConfigured;
        if (!isConfigured) {
          authChanges = null;
        }
        final Stream<AuthUser?> changes = isConfigured
            ? (authChanges ??= auth.authStateChanges)
            : const Stream<AuthUser?>.empty();
        return ConnectedTherapyPage(
          isConfigured: isConfigured,
          authChanges: changes,
          currentUser: () => auth.currentUser,
          onSignIn: () {
            final String redirect = Uri.encodeComponent(
              AppRoutes.onlineTherapyDemoConnectedPath,
            );
            unawaited(
              context.push('${AppRoutes.supabaseAuthPath}?redirect=$redirect'),
            );
          },
          createBindings: () {
            if (origin == null || !auth.isConfigured) {
              throw StateError('Connected therapy is unavailable');
            }
            final String? capturedAccountId = auth.currentUser?.id;
            if (capturedAccountId == null || capturedAccountId.isEmpty) {
              throw StateError('Connected therapy is unavailable');
            }
            final dio = createConnectedTherapySessionDio();
            final ConnectedTherapyApi api = ConnectedTherapyApi(
              dio: dio,
              origin: origin,
              readSession: () {
                final session = readSession();
                if (session == null || session.userId != capturedAccountId) {
                  return null;
                }
                return session;
              },
            );
            return (
              therapists: ConnectedTherapyTherapistRepository(api),
              appointments: ConnectedTherapyAppointmentRepository(
                api,
                const Uuid().v4,
              ),
              admin: ConnectedTherapyAdminApiRepository(api),
              messaging: ConnectedTherapyMessagingApiRepository(api),
              calls: ConnectedTherapyCallApiRepository(api),
              readRole: api.currentRole,
              dispose: () => dio.close(force: true),
            );
          },
        );
      },
    );
  };
}
