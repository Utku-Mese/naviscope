import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:naviscope/l10n/app_localizations.dart';

/// Copies [text] and confirms it with a snack bar.
Future<void> copyToClipboard(BuildContext context, String text) async {
  final messenger = ScaffoldMessenger.of(context);
  final message = AppLocalizations.of(context)!.copiedMessage;
  await Clipboard.setData(ClipboardData(text: text));
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}
