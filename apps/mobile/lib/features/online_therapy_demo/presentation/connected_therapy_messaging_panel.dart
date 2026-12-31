import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_app/app/extensions/build_context_l10n.dart';
import 'package:flutter_bloc_app/app/utils/date_time_formatting.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/message.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/presentation/cubit/connected_therapy_messaging_cubit.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/presentation/cubit/connected_therapy_messaging_state.dart';
import 'package:ilkersevim_type_safe_bloc/ilkersevim_type_safe_bloc.dart';
import 'package:material_ui/material_ui.dart';

part 'connected_therapy_composer.part.dart';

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
            ListTile(
              key: const ValueKey('sent'),
              title: Text(l10n.onlineTherapyConnectedMessageSent),
            ),
          if (state.loadFailed)
            ListTile(
              key: const ValueKey('loadFailed'),
              title: Text(l10n.onlineTherapyConnectedMessagesLoadFailed),
            )
          else if (!state.busy && messages.isEmpty)
            ListTile(
              key: const ValueKey('empty'),
              title: Text(l10n.onlineTherapyConnectedMessagesEmpty),
            ),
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
                        child: _ConnectedTherapyComposer(
                          controller: _composer,
                          state: state,
                          onDiscard: _discard,
                        ),
                      ),
                    ),
                  ] else ...[
                    _ConnectedTherapyComposer(
                      controller: _composer,
                      state: state,
                      onDiscard: _discard,
                    ),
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
    return ListView(
      shrinkWrap: shrinkWrap,
      physics: shrinkWrap ? const NeverScrollableScrollPhysics() : null,
      children: [
        ...notices,
        for (final message in messages)
          ListTile(
            key: ValueKey(message.id),
            title: Text(message.body),
            subtitle: Text(
              message.senderId == widget.accountId
                  ? '${l10n.onlineTherapyConnectedMessageOwn} · ${formatDeviceDateTime(context, message.sentAt)}'
                  : formatDeviceDateTime(context, message.sentAt),
            ),
          ),
      ],
    );
  }
}
