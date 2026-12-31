import 'dart:async';

import 'package:auth/auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_app/app/extensions/build_context_l10n.dart';
import 'package:flutter_bloc_app/app/widgets/common_page_layout.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/connected_therapy_admin_repository.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/connected_therapy_messaging_repository.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/domain.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/repositories.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/presentation/connected_therapy_admin_panel.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/presentation/connected_therapy_booking_panel.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/presentation/connected_therapy_messaging_panel.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/presentation/cubit/call_cubit.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/presentation/cubit/client_booking_cubit.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/presentation/cubit/connected_therapy_admin_cubit.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/presentation/cubit/connected_therapy_messaging_cubit.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/presentation/widgets/online_therapy_call_view.dart';
import 'package:ilkersevim_type_safe_bloc/ilkersevim_type_safe_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

part 'connected_therapy_session.part.dart';

typedef ConnectedTherapyBindings = ({
  Future<TherapyRole> Function() readRole,
  TherapistRepository therapists,
  AppointmentRepository appointments,
  ConnectedTherapyAdminRepository admin,
  ConnectedTherapyMessagingRepository messaging,
  TherapyCallRepository calls,
  VoidCallback dispose,
});

class ConnectedTherapyPage extends StatelessWidget {
  const new({
    super.key,
    required this.isConfigured,
    required this.authChanges,
    required this.currentUser,
    required this.onSignIn,
    required this.createBindings,
  });

  final bool isConfigured;
  final Stream<AuthUser?> authChanges;
  final AuthUser? Function() currentUser;
  final VoidCallback onSignIn;
  final ConnectedTherapyBindings Function() createBindings;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return CommonPageLayout(
      title: l10n.onlineTherapyConnectedTitle,
      body: !isConfigured
          ? Text(l10n.onlineTherapyConnectedUnavailable)
          : StreamBuilder<AuthUser?>(
              stream: authChanges,
              initialData: currentUser(),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Text(l10n.onlineTherapyConnectedLoadFailed);
                }
                final current = currentUser();
                final snapshotUser = snapshot.data;
                if (current == null || snapshotUser == null) {
                  return FilledButton(
                    onPressed: onSignIn,
                    child: Text(l10n.supabaseAuthSignIn),
                  );
                }
                if (snapshotUser.id != current.id) {
                  return const Center(child: CircularProgressIndicator());
                }
                return _ConnectedTherapySession(
                  key: ValueKey<String>(current.id),
                  accountId: current.id,
                  createBindings: createBindings,
                );
              },
            ),
    );
  }
}
