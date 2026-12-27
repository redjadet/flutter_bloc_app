import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_app/app/extensions/build_context_l10n.dart';
import 'package:flutter_bloc_app/app/utils/date_time_formatting.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/message.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/presentation/cubit/connected_therapy_messaging_cubit.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/presentation/cubit/connected_therapy_messaging_state.dart';
import 'package:ilkersevim_type_safe_bloc/ilkersevim_type_safe_bloc.dart';
import 'package:material_ui/material_ui.dart';

class ConnectedTherapyMessagingPanel extends StatefulWidget {
  const new({super.key, required this.accountId, required this.onBack});

  final String accountId;
  final VoidCallback onBack;

  @override
  State<ConnectedTherapyMessagingPanel> createState() =>
      _ConnectedTherapyMessagingPanelState();
}

class _ConnectedTherapyMessagingPanelState
    extends State<ConnectedTherapyMessagingPanel> {
  final TextEditingController _composer = TextEditingController();
  String? _clearedReceiptId;

  @override
  void dispose() {
    _composer.dispose();
    super.dispose();
  }

  void _syncComposer(ConnectedTherapyMessagingState state) {
    if (state.inaccessible) {
      _composer.clear();
      return;
    }
    final pendingBody = state.pendingBody;
    if (pendingBody != null && _composer.text != pendingBody) {
      _composer.value = TextEditingValue(
        text: pendingBody,
        selection: TextSelection.collapsed(offset: pendingBody.length),
      );
    }
    final receiptId = state.receiptId;
    if (receiptId != null &&
        receiptId != _clearedReceiptId &&
        state.pendingRequestId == null &&
        !state.sendFailed) {
      _clearedReceiptId = receiptId;
      _composer.clear();
    }
  }

  void _discard() {
    _composer.clear();
    context.cubit<ConnectedTherapyMessagingCubit>().discardPending();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final material = MaterialLocalizations.of(context);
    return BlocConsumer<
      ConnectedTherapyMessagingCubit,
      ConnectedTherapyMessagingState
    >(
      listener: (context, state) => _syncComposer(state),
      builder: (context, state) {
        final messages = state.messages;
        final notices = [
          if (state.receiptId != null && state.loadFailed)
            ListTile(title: Text(l10n.onlineTherapyConnectedMessageSent)),
          if (state.loadFailed)
            ListTile(title: Text(l10n.onlineTherapyConnectedMessagesLoadFailed))
          else if (!state.busy && messages.isEmpty)
            ListTile(title: Text(l10n.onlineTherapyConnectedMessagesEmpty)),
        ];
        return LayoutBuilder(
          builder: (context, constraints) {
            final column = Column(
              children: [
                ListTile(
                  leading: IconButton(
                    tooltip: material.backButtonTooltip,
                    onPressed: widget.onBack,
                    icon: const Icon(Icons.arrow_back),
                  ),
                  title: Text(l10n.onlineTherapyConnectedMessages),
                  trailing: IconButton(
                    tooltip: material.refreshIndicatorSemanticLabel,
                    onPressed: state.busy || state.inaccessible
                        ? null
                        : () {
                            unawaited(
                              context
                                  .cubit<ConnectedTherapyMessagingCubit>()
                                  .refresh(),
                            );
                          },
                    icon: const Icon(Icons.refresh),
                  ),
                ),
                if (state.busy)
                  Semantics(
                    label: l10n.appInfoLoadingLabel,
                    child: const LinearProgressIndicator(),
                  ),
                if (state.inaccessible)
                  ListTile(
                    title: Text(l10n.onlineTherapyConnectedMessagesUnavailable),
                  )
                else ...[
                  if (constraints.hasBoundedHeight) ...[
                    Expanded(child: _messageList(context, messages, notices)),
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        maxHeight: constraints.maxHeight * 0.6,
                      ),
                      child: SingleChildScrollView(
                        child: _composerArea(context, state),
                      ),
                    ),
                  ] else ...[
                    _composerArea(context, state),
                    _messageList(context, messages, notices, shrinkWrap: true),
                  ],
                ],
              ],
            );
            if (!constraints.hasBoundedHeight) {
              return SingleChildScrollView(child: column);
            }
            return column;
          },
        );
      },
    );
  }

  Widget _messageList(
    BuildContext context,
    List<Message> messages,
    List<Widget> notices, {
    bool shrinkWrap = false,
  }) {
    final l10n = context.l10n;
    return ListView.builder(
      shrinkWrap: shrinkWrap,
      physics: shrinkWrap ? const NeverScrollableScrollPhysics() : null,
      itemCount: notices.length + messages.length,
      itemBuilder: (context, index) {
        if (index < 0 || index >= notices.length + messages.length) {
          return const SizedBox.shrink();
        }
        if (index < notices.length) return notices[index];
        final message = messages[index - notices.length];
        final own = message.senderId == widget.accountId;
        return ListTile(
          title: Text(message.body),
          subtitle: Text(
            own
                ? '${l10n.onlineTherapyConnectedMessageOwn} · ${formatDeviceDateTime(context, message.sentAt)}'
                : formatDeviceDateTime(context, message.sentAt),
          ),
        );
      },
    );
  }

  Widget _composerArea(
    BuildContext context,
    ConnectedTherapyMessagingState state,
  ) {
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
                onPressed: state.busy ? null : _discard,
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
            controller: _composer,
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
                          _composer.text,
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
