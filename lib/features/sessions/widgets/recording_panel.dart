import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:naviscope/l10n/app_localizations.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../state/providers.dart';
import '../../settings/settings_notifier.dart';
import '../recording_actions.dart';
import '../session_format.dart';

/// Recorder at the top of the session list.
class RecordingPanel extends ConsumerWidget {
  const RecordingPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final recording = ref.watch(recordingProvider);
    listenForRecordingFailure(context, ref);
    final active = recording.isRecording;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: active
              ? AppColors.errorRed.withValues(alpha: 0.6)
              : AppColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (active) ...[
            Text(
              recording.pointCount == 0
                  ? l10n.recordWaitingForPosition
                  : l10n.recordInProgress,
              style: AppTypography.bodySecondary,
            ),
            const SizedBox(height: 4),
            _LiveNumbers(recording: recording),
            const SizedBox(height: 12),
          ],
          FilledButton.icon(
            onPressed:
                recording.isBusy ? null : () => toggleRecording(context, ref),
            style: active
                ? FilledButton.styleFrom(
                    minimumSize: const Size(0, 48),
                    backgroundColor: AppColors.errorRed,
                    foregroundColor: AppColors.textOnAccent,
                  )
                : FilledButton.styleFrom(minimumSize: const Size(0, 48)),
            icon: Icon(
              active ? Icons.stop_rounded : Icons.fiber_manual_record,
              size: 20,
            ),
            label: Text(active ? l10n.recordStop : l10n.recordStart),
          ),
          const SizedBox(height: 10),
          Text(
            l10n.recordForegroundNote,
            style: AppTypography.caption
                .copyWith(color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _LiveNumbers extends ConsumerWidget {
  final RecordingState recording;

  const _LiveNumbers({required this.recording});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final distance = ref
        .watch(unitFormatterProvider)
        .distance(recording.distanceMeters);
    return Wrap(
      spacing: 16,
      runSpacing: 4,
      crossAxisAlignment: WrapCrossAlignment.end,
      children: [
        Text(formatElapsed(recording.elapsed),
            style: AppTypography.primaryValue),
        Text('$distance',
            style: AppTypography.secondaryValue),
        Text(l10n.sessionPointCount(recording.pointCount),
            style: AppTypography.secondaryValue
                .copyWith(color: AppColors.textSecondary)),
      ],
    );
  }
}
