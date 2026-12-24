import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:naviscope/l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

const osmCopyrightUrl = 'https://www.openstreetmap.org/copyright';
const privacyPolicyUrl = 'https://naviscope.utkumese.com/privacy';

/// Opens a web page in the browser. Returns false when nothing could open it.
final linkLauncherProvider = Provider<Future<bool> Function(Uri)>(
  (ref) => (uri) => launchUrl(uri, mode: LaunchMode.externalApplication),
);

/// Opens [url] in the browser, or shows the address if there is no browser.
Future<void> openLink(BuildContext context, WidgetRef ref, String url) async {
  final messenger = ScaffoldMessenger.of(context);
  final message = AppLocalizations.of(context)!.linkFailedMessage(url);
  var opened = false;
  try {
    opened = await ref.read(linkLauncherProvider)(Uri.parse(url));
  } catch (_) {
    // Reported below, like a plain "no".
  }
  if (!opened) messenger.showSnackBar(SnackBar(content: Text(message)));
}
