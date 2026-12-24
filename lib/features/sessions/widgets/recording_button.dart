import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:naviscope/l10n/app_localizations.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../state/providers.dart';
import '../recording_actions.dart';
import '../session_format.dart';

/// Start/stop control shown on the dashboard app bar and on the map.
class RecordingButton extends ConsumerWidget {
  const RecordingButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final recording = ref.watch(recordingProvider);
    listenForRecordingFailure(context, ref);

    final active = recording.isRecording;
    final elapsed = formatElapsed(recording.elapsed);
    final label =
        active ? l10n.recordElapsedSemantics(elapsed) : l10n.recordStart;

    return Tooltip(
      message: active ? l10n.recordStop : l10n.recordStart,
      excludeFromSemantics: true,
      child: Semantics(
        button: true,
        enabled: !recording.isBusy,
        label: label,
        excludeSemantics: true,
        onTap: recording.isBusy ? null : () => toggleRecording(context, ref),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            customBorder: const StadiumBorder(),
            onTap:
                recording.isBusy ? null : () => toggleRecording(context, ref),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
              child: Center(
                widthFactor: 1,
                heightFactor: 1,
                child: Container(
                  constraints:
                      const BoxConstraints(minWidth: 40, minHeight: 40),
                  padding: EdgeInsets.symmetric(horizontal: active ? 10 : 0),
                  decoration: ShapeDecoration(
                    color: AppColors.surfaceElevated,
                    shape: StadiumBorder(
                      side: BorderSide(
                        color: active ? AppColors.errorRed : AppColors.border,
                      ),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        active
                            ? Icons.stop_rounded
                            : Icons.fiber_manual_record,
                        size: 20,
                        color: AppColors.errorRed,
                      ),
                      if (active) ...[
                        const SizedBox(width: 4),
                        Text(elapsed, style: AppTypography.denseValue),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
