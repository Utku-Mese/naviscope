import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:naviscope/l10n/app_localizations.dart';
import 'package:share_plus/share_plus.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../shared/clipboard.dart';
import '../../../shared/layout.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/state_view.dart';
import '../../../state/providers.dart';
import '../../permission/location_gate.dart';
import '../geo/coordinate_format.dart';

/// Hands text to the system share sheet.
final shareTextProvider = Provider<Future<void> Function(String)>(
  (ref) => (text) => SharePlus.instance.share(ShareParams(text: text)),
);

enum _Source { current, manual }

/// Shows a position in every supported format: the live one, or one that the
/// user types in. Typing works without location access.
class CoordinatesScreen extends StatefulWidget {
  const CoordinatesScreen({super.key});

  @override
  State<CoordinatesScreen> createState() => _CoordinatesScreenState();
}

class _CoordinatesScreenState extends State<CoordinatesScreen> {
  _Source _source = _Source.current;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.coordinatesTitle)),
      body: Column(
        children: [
          Padding(
            padding: pagePadding(context).copyWith(bottom: 8),
            child: SegmentedButton<_Source>(
              expandedInsets: EdgeInsets.zero,
              showSelectedIcon: false,
              style: SegmentedButton.styleFrom(
                minimumSize: const Size(48, 48),
                foregroundColor: AppColors.textSecondary,
                selectedForegroundColor: AppColors.accentCyan,
                selectedBackgroundColor:
                    AppColors.accentCyan.withValues(alpha: 0.12),
                side: const BorderSide(color: AppColors.borderActive),
                textStyle: AppTypography.body,
              ),
              segments: [
                ButtonSegment(
                  value: _Source.current,
                  label: Text(l10n.coordinatesSourceCurrent),
                ),
                ButtonSegment(
                  value: _Source.manual,
                  label: Text(l10n.coordinatesSourceManual),
                ),
              ],
              selected: {_source},
              onSelectionChanged: (selection) =>
                  setState(() => _source = selection.single),
            ),
          ),
          Expanded(
            child: switch (_source) {
              _Source.current => const LocationGateBody(
                  child: _CurrentPosition(),
                ),
              _Source.manual => const _ManualPosition(),
            },
          ),
        ],
      ),
    );
  }
}

class _CurrentPosition extends ConsumerWidget {
  const _CurrentPosition();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final frameAsync = ref.watch(telemetryStreamProvider);
    final location = frameAsync.valueOrNull?.location;
    if (location == null) {
      return frameAsync.hasError
          ? StateView.error(
              context,
              onRetry: () => ref.invalidate(telemetryStreamProvider),
            )
          : StateView.searching(context);
    }
    return ListView(
      padding: pagePadding(context, top: 0),
      children: [
        _FormatList(
          latitude: location.latitude,
          longitude: location.longitude,
        ),
      ],
    );
  }
}

class _ManualPosition extends StatefulWidget {
  const _ManualPosition();

  @override
  State<_ManualPosition> createState() => _ManualPositionState();
}

class _ManualPositionState extends State<_ManualPosition> {
  final _latitude = TextEditingController();
  final _longitude = TextEditingController();

  @override
  void dispose() {
    _latitude.dispose();
    _longitude.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final latitude = parseLatitude(_latitude.text);
    final longitude = parseLongitude(_longitude.text);

    return ListView(
      padding: pagePadding(context, top: 0),
      children: [
        Text(l10n.coordinatesManualPrompt, style: AppTypography.bodySecondary),
        const SizedBox(height: 14),
        _field(
          controller: _latitude,
          label: l10n.coordinatesLatitude,
          error: latitude == null ? l10n.coordinatesLatitudeError : null,
          action: TextInputAction.next,
        ),
        const SizedBox(height: 12),
        _field(
          controller: _longitude,
          label: l10n.coordinatesLongitude,
          error: longitude == null ? l10n.coordinatesLongitudeError : null,
          action: TextInputAction.done,
        ),
        const SizedBox(height: 16),
        if (latitude != null && longitude != null)
          _FormatList(latitude: latitude, longitude: longitude),
      ],
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String label,
    required String? error,
    required TextInputAction action,
  }) {
    final hasInput = controller.text.trim().isNotEmpty &&
        // A lone minus sign is the start of a number, not a mistake.
        controller.text.trim() != '-';
    return TextField(
      controller: controller,
      style: AppTypography.denseValue.copyWith(fontSize: 16),
      // The plain text keyboard on some phones hides the minus sign; the
      // signed decimal one always has it.
      keyboardType:
          const TextInputType.numberWithOptions(signed: true, decimal: true),
      textInputAction: action,
      onChanged: (_) => setState(() {}),
      decoration: InputDecoration(
        labelText: label,
        errorText: hasInput ? error : null,
      ),
    );
  }
}

class _FormatList extends ConsumerWidget {
  final double latitude;
  final double longitude;

  const _FormatList({required this.latitude, required this.longitude});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final entries = [
      for (final format in CoordinateFormat.values)
        (
          coordinateFormatName(l10n, format),
          formatCoordinate(latitude, longitude, format),
        ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (label, value) in entries)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _FormatCard(label: label, value: value),
          ),
        const SizedBox(height: 6),
        FilledButton.icon(
          onPressed: () => shareText(context, ref, [
            for (final (label, value) in entries)
              if (value != null) '$label: $value',
          ].join('\n')),
          icon: const Icon(Icons.share_outlined, size: 20),
          label: Text(l10n.coordinatesShareAll),
        ),
        const SizedBox(height: 14),
        Text(l10n.coordinatesDatumNote, style: AppTypography.caption),
      ],
    );
  }
}

class _FormatCard extends ConsumerWidget {
  final String label;

  /// Null when the format does not cover the position.
  final String? value;

  const _FormatCard({required this.label, required this.value});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final text = value;
    return AppCard(
      padding: const EdgeInsets.fromLTRB(16, 6, 4, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(label, style: AppTypography.fieldLabel)),
              if (text != null) ...[
                IconButton(
                  onPressed: () => copyToClipboard(context, text),
                  tooltip: l10n.actionCopy,
                  icon: const Icon(Icons.copy_outlined),
                ),
                IconButton(
                  onPressed: () => shareText(context, ref, text),
                  tooltip: l10n.actionShare,
                  icon: const Icon(Icons.share_outlined),
                ),
              ] else
                const SizedBox(height: 48),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Text(
              text ?? l10n.coordinatesOutOfRange,
              style: text == null
                  ? AppTypography.bodySecondary
                  : AppTypography.denseValue.copyWith(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}

/// Opens the share sheet, or says so when it cannot be opened.
Future<void> shareText(BuildContext context, WidgetRef ref, String text) async {
  final messenger = ScaffoldMessenger.of(context);
  final message = AppLocalizations.of(context)!.shareFailedMessage;
  try {
    await ref.read(shareTextProvider)(text);
  } catch (_) {
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }
}

String coordinateFormatName(AppLocalizations l10n, CoordinateFormat format) =>
    switch (format) {
      CoordinateFormat.decimal => l10n.coordinatesDecimal,
      CoordinateFormat.dms => l10n.coordinatesDms,
      CoordinateFormat.utm => l10n.coordinatesUtm,
      CoordinateFormat.mgrs => l10n.coordinatesMgrs,
    };
