import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_app/app/extensions/build_context_l10n.dart';
import 'package:flutter_bloc_app/app/utils/date_time_formatting.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/domain.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/presentation/cubit/client_booking_cubit.dart';
import 'package:ilkersevim_type_safe_bloc/ilkersevim_type_safe_bloc.dart';
import 'package:material_ui/material_ui.dart';

class ConnectedTherapyBookingPanel extends StatelessWidget {
  const new({
    super.key,
    required this.role,
    required this.day,
    required this.onDayChanged,
    this.onOpenMessages,
    this.onOpenCall,
  });

  final TherapyRole role;
  final DateTime day;
  final ValueChanged<DateTime> onDayChanged;
  final ValueChanged<Appointment>? onOpenMessages;
  final ValueChanged<Appointment>? onOpenCall;

  bool get _client => role == TherapyRole.client;

  DateTime get _calendarDay => DateTime.utc(day.year, day.month, day.day);

  bool _sameUtcDay(DateTime instant) {
    final utc = instant.toUtc();
    final calendar = _calendarDay;
    return utc.year == calendar.year &&
        utc.month == calendar.month &&
        utc.day == calendar.day;
  }

  String get _dateText {
    final calendar = _calendarDay;
    final y = calendar.year.toString().padLeft(4, '0');
    final m = calendar.month.toString().padLeft(2, '0');
    final d = calendar.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  Future<void> _pick(BuildContext context) async {
    final calendar = _calendarDay;
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.utc(calendar.year, calendar.month, calendar.day),
      firstDate: DateTime.utc(calendar.year - 1),
      lastDate: DateTime.utc(calendar.year + 2),
    );
    if (!context.mounted || picked == null) return;
    onDayChanged(DateTime.utc(picked.year, picked.month, picked.day));
  }

  void _retry(BuildContext context) {
    final cubit = context.cubit<ClientBookingCubit>();
    if (_client) {
      unawaited(cubit.refresh());
    } else {
      unawaited(cubit.loadAppointments());
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<ClientBookingCubit, ClientBookingState>(
      builder: (context, state) {
        final slots = state.availability
            .where((slot) => _sameUtcDay(slot.startAt))
            .toList();
        final failed = state.errorMessage != null;
        final busy = state.isBusy;
        final openMessages = onOpenMessages;
        final openCall = onOpenCall;
        return ListView(
          children: [
            ListTile(
              enabled: !busy,
              title: Text(l10n.onlineTherapyConnectedDate),
              subtitle: Text(_dateText),
              onTap: busy ? null : () => _pick(context),
            ),
            if (busy)
              Semantics(
                label: l10n.appInfoLoadingLabel,
                child: const LinearProgressIndicator(),
              ),
            if (failed)
              ListTile(
                title: Text(l10n.onlineTherapyConnectedLoadFailed),
                trailing: TextButton(
                  onPressed: busy ? null : () => _retry(context),
                  child: Text(l10n.retryButtonShortLabel),
                ),
              ),
            if (_client) ...[
              ListTile(title: Text(l10n.onlineTherapyDemoNavTherapists)),
              for (final therapist in state.therapists)
                ListTile(
                  enabled: !busy,
                  title: Text(therapist.title),
                  selected: state.selectedTherapistId == therapist.id,
                  onTap: busy
                      ? null
                      : () => context
                            .cubit<ClientBookingCubit>()
                            .selectTherapist(therapist.id),
                ),
              if (!busy && !failed && slots.isEmpty)
                ListTile(title: Text(l10n.onlineTherapyConnectedNoSlots)),
              for (final slot in slots)
                ListTile(
                  title: Text(formatDeviceDateTime(context, slot.startAt)),
                  trailing: TextButton(
                    onPressed: busy
                        ? null
                        : () {
                            unawaited(
                              context
                                  .cubit<ClientBookingCubit>()
                                  .createAppointmentFromSlot(slot),
                            );
                          },
                    child: Text(l10n.bookButtonLabel),
                  ),
                ),
            ],
            ListTile(title: Text(l10n.onlineTherapyDemoNavAppointments)),
            if (!busy && !failed && state.appointments.isEmpty)
              ListTile(title: Text(l10n.onlineTherapyConnectedNoAppointments)),
            for (final appointment in state.appointments)
              ListTile(
                title: Text(formatDeviceDateTime(context, appointment.startAt)),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      appointment.status == AppointmentStatus.cancelled
                          ? l10n.cancelledLabel
                          : l10n.bookedLabel,
                    ),
                    if (appointment.status != AppointmentStatus.cancelled)
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          if (openCall != null &&
                              role != TherapyRole.admin &&
                              appointment.status == AppointmentStatus.confirmed)
                            IconButton(
                              tooltip: l10n.onlineTherapyDemoNavCall,
                              onPressed: busy
                                  ? null
                                  : () => openCall(appointment),
                              icon: const Icon(Icons.videocam_outlined),
                            ),
                          if (openMessages != null && role != TherapyRole.admin)
                            IconButton(
                              tooltip: l10n.onlineTherapyConnectedMessages,
                              onPressed: busy
                                  ? null
                                  : () => openMessages(appointment),
                              icon: const Icon(Icons.forum_outlined),
                            ),
                          TextButton(
                            onPressed: busy
                                ? null
                                : () {
                                    unawaited(
                                      context
                                          .cubit<ClientBookingCubit>()
                                          .cancelAppointment(appointment.id),
                                    );
                                  },
                            child: Text(l10n.cancelButtonLabel),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}
