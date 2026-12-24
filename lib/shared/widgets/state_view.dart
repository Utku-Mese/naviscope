import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:naviscope/l10n/app_localizations.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_typography.dart';

/// Fills the space of a screen that has no data to show: says what is going
/// on in plain words and offers a way forward.
class StateView extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String message;
  final String? note;

  /// Extra rows between the message and the button.
  final List<Widget> details;

  /// Shows a progress ring around the icon while the app keeps trying.
  final bool isBusy;
  final String? actionLabel;
  final VoidCallback? onAction;
  final String? secondaryLabel;
  final VoidCallback? onSecondary;

  const StateView({
    super.key,
    required this.icon,
    this.color = AppColors.accentCyan,
    required this.title,
    required this.message,
    this.note,
    this.details = const [],
    this.isBusy = false,
    this.actionLabel,
    this.onAction,
    this.secondaryLabel,
    this.onSecondary,
  });

  /// No position has arrived yet.
  factory StateView.searching(BuildContext context, {String? note}) {
    final l10n = AppLocalizations.of(context)!;
    return StateView(
      icon: Icons.gps_not_fixed,
      isBusy: true,
      title: l10n.stateSearchingTitle,
      message: l10n.stateSearchingBody,
      note: note,
      actionLabel: l10n.stateSearchingAction,
      onAction: () => context.push('/learn'),
    );
  }

  /// The platform reported an error; [onRetry] starts over.
  factory StateView.error(BuildContext context, {required VoidCallback onRetry}) {
    final l10n = AppLocalizations.of(context)!;
    return StateView(
      icon: Icons.gps_off_outlined,
      color: AppColors.errorRed,
      title: l10n.stateErrorTitle,
      message: l10n.stateErrorBody,
      actionLabel: l10n.actionRetry,
      onAction: onRetry,
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: SafeArea(
            top: false,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: Padding(
                  padding: const EdgeInsets.all(28),
                  child: _content(),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _content() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: SizedBox.square(
            dimension: 88,
            child: Stack(
              fit: StackFit.expand,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.surfaceElevated,
                    shape: BoxShape.circle,
                    border: Border.all(color: color.withValues(alpha: 0.4)),
                  ),
                  child: Icon(icon, size: 40, color: color),
                ),
                if (isBusy)
                  CircularProgressIndicator(strokeWidth: 2, color: color),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        Semantics(
          header: true,
          child: Text(
            title,
            style: AppTypography.screenTitle.copyWith(fontSize: 20),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          message,
          style: AppTypography.bodySecondary,
          textAlign: TextAlign.center,
        ),
        if (details.isNotEmpty) ...[const SizedBox(height: 10), ...details],
        if (actionLabel != null) ...[
          const SizedBox(height: 28),
          FilledButton(
            onPressed: onAction,
            child: Text(actionLabel!, textAlign: TextAlign.center),
          ),
        ],
        if (secondaryLabel != null) ...[
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: onSecondary,
            child: Text(secondaryLabel!, textAlign: TextAlign.center),
          ),
        ],
        if (note != null) ...[
          const SizedBox(height: 20),
          Text(
            note!,
            style: AppTypography.caption,
            textAlign: TextAlign.center,
          ),
        ],
      ],
    );
  }
}
