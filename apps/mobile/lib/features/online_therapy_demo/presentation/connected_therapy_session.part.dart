part of 'connected_therapy_page.dart';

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
    } on Object catch (error, stackTrace) {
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
