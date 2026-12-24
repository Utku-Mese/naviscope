import 'package:flutter/material.dart';
import 'package:naviscope/l10n/app_localizations.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_typography.dart';
import '../../shared/layout.dart';

/// A short guide to satellite positioning. Entirely offline.
class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final sections = [
      (Icons.public_outlined, l10n.learnHowTitle, l10n.learnHowBody),
      (Icons.satellite_alt_outlined, l10n.learnSystemsTitle, l10n.learnSystemsBody),
      (Icons.gps_fixed, l10n.learnFixTitle, l10n.learnFixBody),
      (Icons.signal_cellular_alt, l10n.learnCn0Title, l10n.learnCn0Body),
      (Icons.scatter_plot_outlined, l10n.learnDopTitle, l10n.learnDopBody),
      (Icons.call_split, l10n.learnMultipathTitle, l10n.learnMultipathBody),
      (Icons.graphic_eq, l10n.learnDualTitle, l10n.learnDualBody),
      (Icons.tune_outlined, l10n.learnNumbersTitle, l10n.learnNumbersBody),
      (Icons.lightbulb_outline, l10n.learnTipsTitle, l10n.learnTipsBody),
      (Icons.wifi, l10n.learnIndoorTitle, l10n.learnIndoorBody),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(l10n.learnScreenTitle)),
      body: ListView(
        padding: pagePadding(context),
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surfaceElevated,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.menu_book_outlined,
                        size: 20, color: AppColors.accentCyan),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n.learnIntroTitle,
                        style: AppTypography.sectionHeader,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  l10n.learnIntroBody,
                  style: AppTypography.bodySecondary.copyWith(height: 1.55),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          for (final (icon, title, body) in sections)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _LearnExpansion(icon: icon, title: title, body: body),
            ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.warningAmber.withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.warningAmber.withValues(alpha: 0.25),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.info_outline,
                    size: 18, color: AppColors.warningAmber),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    l10n.learnDisclaimer,
                    style: AppTypography.caption.copyWith(
                      color: AppColors.warningAmber.withValues(alpha: 0.9),
                      height: 1.45,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LearnExpansion extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;

  const _LearnExpansion({
    required this.icon,
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    final border = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
      side: const BorderSide(color: AppColors.border),
    );

    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: Material(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        child: ExpansionTile(
          tilePadding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
          childrenPadding:
              const EdgeInsets.fromLTRB(14, 0, 14, 14),
          shape: border,
          collapsedShape: border,
          leading: Icon(icon, color: AppColors.accentCyan, size: 22),
          iconColor: AppColors.textSecondary,
          collapsedIconColor: AppColors.textSecondary,
          title: Text(
            title,
            style: AppTypography.body.copyWith(fontWeight: FontWeight.w600),
          ),
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: _BodyText(body),
            ),
          ],
        ),
      ),
    );
  }
}

/// Paragraphs separated by newlines. Lines starting with "•" get a hanging
/// indent, so wrapped bullet points stay easy to scan.
class _BodyText extends StatelessWidget {
  final String text;

  const _BodyText(this.text);

  @override
  Widget build(BuildContext context) {
    final style = AppTypography.bodySecondary.copyWith(height: 1.5);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final line in text.split('\n'))
          if (line.isEmpty)
            const SizedBox(height: 10)
          else if (line.startsWith('• '))
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('•  ', style: style),
                  Expanded(child: Text(line.substring(2), style: style)),
                ],
              ),
            )
          else
            Text(line, style: style),
      ],
    );
  }
}
