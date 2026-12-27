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
import 'package:flutter_bloc_app/features/online_therapy_demo/presentation/cubit/client_booking_cubit.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/presentation/cubit/connected_therapy_admin_cubit.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/presentation/cubit/connected_therapy_messaging_cubit.dart';
import 'package:ilkersevim_type_safe_bloc/ilkersevim_type_safe_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

typedef ConnectedTherapyBindings = ({
  Future<TherapyRole> Function() readRole,
  TherapistRepository therapists,
  AppointmentRepository appointments,
  ConnectedTherapyAdminRepository admin,
  ConnectedTherapyMessagingRepository messaging,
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
                if (current == null) {
                  return FilledButton(
                    onPressed: onSignIn,
                    child: Text(l10n.supabaseAuthSignIn),
                  );
                }
                final snapshotUser = snapshot.data;
                if (snapshotUser == null) {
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

class _ConnectedTherapySession extends StatefulWidget {
  const new({super.key, required this.accountId, required this.createBindings});

  final String accountId;
  final ConnectedTherapyBindings Function() createBindings;

  @override
  State<_ConnectedTherapySession> createState() =>
      _ConnectedTherapySessionState();
}

class _ConnectedTherapySessionState extends State<_ConnectedTherapySession> {
  ConnectedTherapyBindings? _bindings;
  late Future<TherapyRole> _roleFuture;
  late DateTime _day;
  Appointment? _thread;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _day = DateTime.utc(now.year, now.month, now.day);
    _roleFuture = _openSession();
  }

  Future<TherapyRole> _openSession() async {
    try {
      final previous = _bindings;
      _bindings = null;
      previous?.dispose();
      final bindings = widget.createBindings();
      _bindings = bindings;
      return await bindings.readRole();
    } catch (error, stackTrace) {
      final failed = _bindings;
      _bindings = null;
      failed?.dispose();
      Error.throwWithStackTrace(error, stackTrace);
    }
  }

  @override
  void dispose() {
    _bindings?.dispose();
    _bindings = null;
    super.dispose();
  }

  void _retryRole() {
    setState(() {
      _roleFuture = _openSession();
    });
  }

  void _onDayChanged(BuildContext context, DateTime day) {
    if (!mounted) return;
    setState(() {
      _day = DateTime.utc(day.year, day.month, day.day);
    });
    final cubit = context.cubit<ClientBookingCubit>();
    final selectedId = cubit.state.selectedTherapistId;
    if (selectedId != null) {
      unawaited(cubit.loadAvailability(therapistId: selectedId));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FutureBuilder<TherapyRole>(
      future: _roleFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        final role = snapshot.data;
        final bindings = _bindings;
        if (snapshot.hasError || role == null || bindings == null) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(l10n.onlineTherapyConnectedLoadFailed),
              TextButton(
                onPressed: _retryRole,
                child: Text(l10n.retryButtonShortLabel),
              ),
            ],
          );
        }
        return BlocProvider(
          create: (_) {
            final cubit = ClientBookingCubit(
              therapists: bindings.therapists,
              appointments: bindings.appointments,
              availabilityDay: () => _day,
            );
            if (role == TherapyRole.client) {
              unawaited(cubit.refresh());
            } else {
              unawaited(cubit.loadAppointments());
            }
            return cubit;
          },
          child: Builder(
            builder: (context) {
              final thread = _thread;
              if (thread != null &&
                  role != TherapyRole.admin &&
                  thread.status != AppointmentStatus.cancelled) {
                return BlocProvider(
                  key: ValueKey<String>(thread.id),
                  create: (_) {
                    final cubit = ConnectedTherapyMessagingCubit(
                      repository: bindings.messaging,
                      appointmentId: thread.id,
                      createRequestId: const Uuid().v4,
                    );
                    unawaited(cubit.refresh());
                    return cubit;
                  },
                  child: ConnectedTherapyMessagingPanel(
                    accountId: widget.accountId,
                    onBack: () {
                      if (!mounted) return;
                      setState(() => _thread = null);
                      final cubit = context.cubit<ClientBookingCubit>();
                      if (role == TherapyRole.client) {
                        unawaited(cubit.refresh());
                      } else {
                        unawaited(cubit.loadAppointments());
                      }
                    },
                  ),
                );
              }
              final appointmentsPanel = ConnectedTherapyBookingPanel(
                role: role,
                day: _day,
                onDayChanged: (day) => _onDayChanged(context, day),
                onOpenMessages: role == TherapyRole.admin
                    ? null
                    : (appointment) {
                        if (appointment.status == AppointmentStatus.cancelled) {
                          return;
                        }
                        setState(() => _thread = appointment);
                      },
              );
              if (role != TherapyRole.admin) {
                return appointmentsPanel;
              }
              return BlocProvider<ConnectedTherapyAdminCubit>(
                create: (_) {
                  final cubit = ConnectedTherapyAdminCubit(bindings.admin);
                  unawaited(cubit.refresh());
                  return cubit;
                },
                child: ConnectedTherapyAdminPanel(
                  appointments: appointmentsPanel,
                ),
              );
            },
          ),
        );
      },
    );
  }
}
