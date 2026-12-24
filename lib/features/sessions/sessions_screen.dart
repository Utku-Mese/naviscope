import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:naviscope/l10n/app_localizations.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_typography.dart';
import '../../domain/models/recorded_session.dart';
import '../../state/providers.dart';
import '../settings/settings_notifier.dart';
import 'session_actions.dart';
import 'session_detail_screen.dart';
import 'session_format.dart';
import 'widgets/recording_panel.dart';

/// List of recorded sessions. Opened from the "More" tab via `/sessions`.
class SessionsScreen extends ConsumerWidget {
  const SessionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final sessions = ref.watch(sessionListProvider);
    final items = sessions.valueOrNull;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.sessionsTitle)),
      body: SafeArea(
        top: false,
        child: CustomScrollView(
          slivers: [
            const SliverPadding(
              padding: EdgeInsets.fromLTRB(16, 8, 16, 16),
              sliver: SliverToBoxAdapter(child: RecordingPanel()),
            ),
            if (items == null)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: sessions.hasError
                      ? _LoadError(
                          onRetry: () => ref.invalidate(sessionListProvider))
                      : const CircularProgressIndicator(),
                ),
              )
            else if (items.isEmpty)
              const SliverFillRemaining(
                hasScrollBody: false,
                child: _EmptyState(),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                sliver: SliverList.separated(
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (_, i) => _SessionCard(
                      key: ValueKey(items[i].id), session: items[i]),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _LoadError extends StatelessWidget {
  final VoidCallback onRetry;

  const _LoadError({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(l10n.sessionListLoadFailed,
              style: AppTypography.bodySecondary, textAlign: TextAlign.center),
          const SizedBox(height: 12),
          OutlinedButton(onPressed: onRetry, child: Text(l10n.sessionRetry)),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.route_outlined,
              size: 48, color: AppColors.textSecondary),
          const SizedBox(height: 16),
          Text(l10n.sessionEmptyTitle,
              style: AppTypography.screenTitle, textAlign: TextAlign.center),
          const SizedBox(height: 8),
          Text(l10n.sessionEmptyBody,
              style: AppTypography.bodySecondary, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

class _SessionCard extends ConsumerWidget {
  final SessionSummary session;

  const _SessionCard({super.key, required this.session});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final stats = session.stats;
    final formatter = ref.watch(unitFormatterProvider);
    final accuracy = stats.averageAccuracy;

    return Material(
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: AppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(
          builder: (_) => SessionDetailScreen(session: session),
        )),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 4, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          sessionTitle(session, l10n),
                          style: AppTypography.screenTitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (session.name != null)
                          Text(
                            formatSessionDate(session.startedAt, l10n),
                            style: AppTypography.caption
                                .copyWith(color: AppColors.textSecondary),
                          ),
                        if (session.interrupted)
                          Text(
                            l10n.sessionInterrupted,
                            style: AppTypography.caption
                                .copyWith(color: AppColors.warningAmber),
                          ),
                      ],
                    ),
                  ),
                  SessionMenu(session: session),
                ],
              ),
              const SizedBox(height: 4),
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Wrap(
                  spacing: 20,
                  runSpacing: 8,
                  children: [
                    _Metric(l10n.sessionDuration,
                        formatElapsed(stats.duration)),
                    _Metric(l10n.sessionDistance,
                        '${formatter.distance(stats.distanceMeters)}'),
                    _Metric(l10n.sessionPoints, '${stats.pointCount}'),
                    if (accuracy != null)
                      _Metric(l10n.sessionAvgAccuracy,
                          '±${formatter.accuracy(accuracy)}'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  final String label;
  final String value;

  const _Metric(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label,
            style: AppTypography.caption
                .copyWith(color: AppColors.textSecondary)),
        Text(value, style: AppTypography.denseValue),
      ],
    );
  }
}
