import 'package:flutter/widgets.dart';

/// Upper-cases [text] by the rules of the app language. Dart's own
/// `toUpperCase` turns the Turkish "i" into "I" instead of "İ".
String localizedUpper(BuildContext context, String text) =>
    upperCaseFor(Localizations.localeOf(context).languageCode, text);

String upperCaseFor(String languageCode, String text) {
  if (languageCode != 'tr') return text.toUpperCase();
  return text.replaceAll('i', 'İ').replaceAll('ı', 'I').toUpperCase();
}
