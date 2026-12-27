part of 'connected_therapy_admin_panel.dart';

class _AuditTab extends StatelessWidget {
  const _AuditTab();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ConnectedTherapyAdminCubit, ConnectedTherapyAdminState>(
      builder: (context, state) {
        final gate = _statusView(context, state);
        if (gate != null) return gate;
        final snapshot = state.snapshot!;
        return RefreshIndicator(
          onRefresh: () =>
              context.cubit<ConnectedTherapyAdminCubit>().refresh(),
          child: snapshot.events.isEmpty
              ? _EmptyList(message: context.l10n.onlineTherapyAdminNoEvents)
              : ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: snapshot.events.length,
                  itemBuilder: (context, index) {
                    final event = snapshot.events[index];
                    final l10n = context.l10n;
                    final eventName = switch (event.kind) {
                      TherapyAdminAuditKind.bookingCreated =>
                        l10n.onlineTherapyAdminAuditBookingCreated,
                      TherapyAdminAuditKind.bookingCancelled =>
                        l10n.onlineTherapyAdminAuditBookingCancelled,
                      TherapyAdminAuditKind.therapistVerificationChanged =>
                        l10n.onlineTherapyAdminAuditVerificationChanged,
                    };
                    String? therapistName;
                    final therapistId = event.therapistId;
                    if (therapistId != null) {
                      for (final candidate in snapshot.candidates) {
                        if (candidate.id == therapistId) {
                          therapistName = candidate.title;
                          break;
                        }
                      }
                    }
                    final showStatus =
                        event.kind ==
                            TherapyAdminAuditKind
                                .therapistVerificationChanged &&
                        event.verified != null;
                    return Padding(
                      key: ValueKey(event.id),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(eventName),
                          Text(
                            formatDeviceDateTime(
                              context,
                              event.occurredAt.toLocal(),
                            ),
                          ),
                          if (therapistName != null) Text(therapistName),
                          if (showStatus)
                            Text(
                              event.verified!
                                  ? l10n.onlineTherapyAdminVerified
                                  : l10n.onlineTherapyAdminUnverified,
                            ),
                        ],
                      ),
                    );
                  },
                ),
        );
      },
    );
  }
}
