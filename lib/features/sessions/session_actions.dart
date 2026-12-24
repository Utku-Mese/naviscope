import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:naviscope/l10n/app_localizations.dart';

import '../../app/theme/app_colors.dart';
import '../../data/sessions/session_export.dart';
import '../../data/sessions/session_share.dart';
import '../../domain/models/recorded_session.dart';
import '../../state/providers.dart';
import 'session_format.dart';

/// Asks for a new name and stores it.
Future<void> renameSession(
    BuildContext context, WidgetRef ref, SessionSummary session) async {
  final container = ProviderScope.containerOf(context, listen: false);
  final messenger = ScaffoldMessenger.of(context);
  final l10n = AppLocalizations.of(context)!;
  final name = await showDialog<String>(
    context: context,
    builder: (_) => _RenameDialog(initial: session.name ?? ''),
  );
  if (name == null) return;
  try {
    await container.read(sessionStoreProvider).rename(session.id, name);
  } catch (_) {
    messenger.showSnackBar(SnackBar(content: Text(l10n.sessionActionFailed)));
  }
  container.invalidate(sessionListProvider);
  container.invalidate(sessionDetailProvider(session.id));
}

/// Returns true when the user confirmed and the session is gone.
Future<bool> deleteSession(
    BuildContext context, WidgetRef ref, SessionSummary session) async {
  final container = ProviderScope.containerOf(context, listen: false);
  final messenger = ScaffoldMessenger.of(context);
  final l10n = AppLocalizations.of(context)!;
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      backgroundColor: AppColors.surfaceElevated,
      scrollable: true,
      title: Text(l10n.sessionDeleteTitle),
      content: Text(l10n.sessionDeleteBody(sessionTitle(session, l10n))),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: Text(l10n.sessionCancel),
        ),
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, true),
          style: TextButton.styleFrom(foregroundColor: AppColors.errorRed),
          child: Text(l10n.sessionDelete),
        ),
      ],
    ),
  );
  if (confirmed != true) return false;
  try {
    await container.read(sessionStoreProvider).delete(session.id);
  } catch (_) {
    messenger.showSnackBar(SnackBar(content: Text(l10n.sessionActionFailed)));
    return false;
  } finally {
    container.invalidate(sessionListProvider);
  }
  // Not awaited: the session itself is already gone.
  unawaited(clearSharedSessionFiles().catchError((_) {}));
  return true;
}

/// Opens the system share sheet with the session as a file.
Future<void> exportSession(BuildContext context, WidgetRef ref,
    SessionSummary summary, SessionExportFormat format) async {
  final container = ProviderScope.containerOf(context, listen: false);
  final messenger = ScaffoldMessenger.of(context);
  final l10n = AppLocalizations.of(context)!;
  try {
    final session = await container.read(sessionStoreProvider).load(summary.id);
    if (session == null) throw StateError('Session is gone');
    await shareSession(session, format,
        subject: sessionTitle(session.summary, l10n));
  } catch (_) {
    messenger.showSnackBar(SnackBar(content: Text(l10n.sessionExportFailed)));
  }
}

enum SessionAction { exportGpx, exportCsv, rename, delete }

/// Overflow menu shared by the list and the detail screen.
class SessionMenu extends ConsumerWidget {
  final SessionSummary session;
  final VoidCallback? onDeleted;

  const SessionMenu({super.key, required this.session, this.onDeleted});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    PopupMenuItem<SessionAction> item(
            SessionAction action, IconData icon, String label,
            {Color? color}) =>
        PopupMenuItem(
          value: action,
          child: Row(
            children: [
              Icon(icon, size: 20, color: color),
              const SizedBox(width: 12),
              Flexible(child: Text(label, style: TextStyle(color: color))),
            ],
          ),
        );

    return PopupMenuButton<SessionAction>(
      tooltip: l10n.sessionActions,
      color: AppColors.surfaceElevated,
      onSelected: (action) async {
        switch (action) {
          case SessionAction.exportGpx:
            await exportSession(context, ref, session, SessionExportFormat.gpx);
          case SessionAction.exportCsv:
            await exportSession(context, ref, session, SessionExportFormat.csv);
          case SessionAction.rename:
            await renameSession(context, ref, session);
          case SessionAction.delete:
            if (await deleteSession(context, ref, session)) onDeleted?.call();
        }
      },
      itemBuilder: (_) => [
        item(SessionAction.exportGpx, Icons.route_outlined,
            l10n.sessionExportGpx),
        item(SessionAction.exportCsv, Icons.table_rows_outlined,
            l10n.sessionExportCsv),
        item(SessionAction.rename, Icons.edit_outlined, l10n.sessionRename),
        item(SessionAction.delete, Icons.delete_outline, l10n.sessionDelete,
            color: AppColors.errorRed),
      ],
    );
  }
}

class _RenameDialog extends StatefulWidget {
  final String initial;

  const _RenameDialog({required this.initial});

  @override
  State<_RenameDialog> createState() => _RenameDialogState();
}

class _RenameDialogState extends State<_RenameDialog> {
  late final _controller = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() => Navigator.pop(context, _controller.text);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      backgroundColor: AppColors.surfaceElevated,
      scrollable: true,
      title: Text(l10n.sessionRenameTitle),
      content: TextField(
        controller: _controller,
        autofocus: true,
        maxLength: 60,
        textCapitalization: TextCapitalization.sentences,
        textInputAction: TextInputAction.done,
        onSubmitted: (_) => _submit(),
        decoration: InputDecoration(
          labelText: l10n.sessionNameLabel,
          helperText: l10n.sessionNameHelper,
          helperMaxLines: 2,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.sessionCancel),
        ),
        TextButton(onPressed: _submit, child: Text(l10n.sessionSave)),
      ],
    );
  }
}
