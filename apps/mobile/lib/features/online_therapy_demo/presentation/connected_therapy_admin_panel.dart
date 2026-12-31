import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_app/app/extensions/build_context_l10n.dart';
import 'package:flutter_bloc_app/app/utils/date_time_formatting.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/connected_therapy_admin_repository.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/presentation/cubit/connected_therapy_admin_cubit.dart';
import 'package:ilkersevim_type_safe_bloc/ilkersevim_type_safe_bloc.dart';
import 'package:material_ui/material_ui.dart';

part 'connected_therapy_admin_audit.part.dart';

class ConnectedTherapyAdminPanel extends StatelessWidget {
  const new({required this.appointments, super.key});

  final Widget appointments;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<ConnectedTherapyAdminCubit, ConnectedTherapyAdminState>(
      buildWhen: (previous, current) {
        final previousDenied =
            previous.error == ConnectedTherapyAdminError.accessDenied;
        final currentDenied =
            current.error == ConnectedTherapyAdminError.accessDenied;
        return previousDenied != currentDenied || previous.busy != current.busy;
      },
      builder: (context, state) {
        if (state.error == ConnectedTherapyAdminError.accessDenied) {
          return _ErrorView(
            message: l10n.onlineTherapyAdminDenied,
            busy: state.busy,
          );
        }
        return DefaultTabController(
          length: 3,
          child: Column(
            children: [
              TabBar(
                isScrollable: true,
                tabs: [
                  Tab(text: l10n.onlineTherapyDemoNavAppointments),
                  Tab(text: l10n.onlineTherapyDemoNavTherapistVerification),
                  Tab(text: l10n.onlineTherapyDemoNavAuditFeed),
                ],
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    appointments,
                    const _VerificationTab(),
                    const _AuditTab(),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _VerificationTab extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ConnectedTherapyAdminCubit, ConnectedTherapyAdminState>(
      builder: (context, state) {
        final snapshot = state.snapshot;
        if (snapshot == null ||
            state.error == ConnectedTherapyAdminError.accessDenied) {
          return _unavailableStatusView(context, state);
        }
        final actionsEnabled = !state.busy && state.error == null;
        return RefreshIndicator(
          onRefresh: () =>
              context.cubit<ConnectedTherapyAdminCubit>().refresh(),
          child: snapshot.candidates.isEmpty
              ? _EmptyList(message: context.l10n.onlineTherapyAdminNoCandidates)
              : ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: snapshot.candidates.length,
                  itemBuilder: (context, index) {
                    final candidate = snapshot.candidates[index];
                    final l10n = context.l10n;
                    return Padding(
                      key: ValueKey(candidate.id),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(candidate.title),
                          Wrap(
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: 8,
                            children: [
                              Text(
                                candidate.verified
                                    ? l10n.onlineTherapyAdminVerified
                                    : l10n.onlineTherapyAdminUnverified,
                              ),
                              TextButton(
                                onPressed: actionsEnabled
                                    ? () => context
                                          .cubit<ConnectedTherapyAdminCubit>()
                                          .setVerification(
                                            therapistId: candidate.id,
                                            verified: !candidate.verified,
                                          )
                                    : null,
                                child: Text(
                                  candidate.verified
                                      ? l10n.onlineTherapyAdminRevoke
                                      : l10n.onlineTherapyAdminVerify,
                                ),
                              ),
                            ],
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

class _EmptyList extends StatelessWidget {
  const new({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        Padding(
          padding: const EdgeInsets.all(24),
          child: Text(message, textAlign: TextAlign.center),
        ),
      ],
    );
  }
}

class _ErrorView extends StatelessWidget {
  const new({required this.message, required this.busy});

  final String message;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message, textAlign: TextAlign.center),
          TextButton(
            onPressed: busy
                ? null
                : () => context.cubit<ConnectedTherapyAdminCubit>().refresh(),
            child: Text(context.l10n.retryButtonShortLabel),
          ),
        ],
      ),
    );
  }
}

Widget _unavailableStatusView(
  BuildContext context,
  ConnectedTherapyAdminState state,
) {
  final l10n = context.l10n;
  if (state.error == ConnectedTherapyAdminError.accessDenied) {
    return _ErrorView(message: l10n.onlineTherapyAdminDenied, busy: state.busy);
  }
  if (state.busy || state.error == null) {
    return const Center(child: CircularProgressIndicator());
  }
  return _ErrorView(
    message: l10n.onlineTherapyAdminLoadFailed,
    busy: state.busy,
  );
}
