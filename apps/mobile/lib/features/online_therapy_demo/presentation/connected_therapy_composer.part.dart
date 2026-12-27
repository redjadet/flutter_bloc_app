part of 'connected_therapy_messaging_panel.dart';

class _ConnectedTherapyComposer extends StatelessWidget {
  const new({
    required this.controller,
    required this.state,
    required this.onDiscard,
  });

  final TextEditingController controller;
  final ConnectedTherapyMessagingState state;
  final VoidCallback onDiscard;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (state.sendFailed)
          ListTile(title: Text(l10n.onlineTherapyConnectedMessageSendFailed)),
        if (state.sendRejected)
          ListTile(title: Text(l10n.onlineTherapyConnectedMessageRejected)),
        if (state.pendingRequestId != null)
          Wrap(
            children: [
              TextButton(
                onPressed: state.busy ? null : onDiscard,
                child: Text(l10n.onlineTherapyConnectedMessageDiscard),
              ),
              TextButton(
                onPressed: state.busy
                    ? null
                    : () {
                        unawaited(
                          context
                              .cubit<ConnectedTherapyMessagingCubit>()
                              .retryPending(),
                        );
                      },
                child: Text(l10n.retryButtonShortLabel),
              ),
            ],
          ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller: controller,
            enabled: !state.composerLocked,
            minLines: 2,
            maxLines: 4,
            decoration: InputDecoration(
              labelText: l10n.onlineTherapyConnectedMessageInput,
            ),
          ),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: FilledButton(
              onPressed: state.composerLocked
                  ? null
                  : () {
                      unawaited(
                        context.cubit<ConnectedTherapyMessagingCubit>().send(
                          controller.text,
                        ),
                      );
                    },
              child: Text(l10n.sendButtonLabel),
            ),
          ),
        ),
      ],
    );
  }
}
