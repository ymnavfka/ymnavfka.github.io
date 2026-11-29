import 'package:flutter/material.dart';

import '../core/layout.dart';
import '../core/localization.dart';
import '../core/theme.dart';
import '../data/resume.dart';
import '../data/resume_model.dart';
import '../data/ui_strings.dart';
import '../widgets/download_resume_button.dart';
import '../widgets/reveal.dart';
import '../widgets/section_shell.dart';
import '../widgets/surface_card.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final timeline = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (index, entry) in resume.timeline.indexed)
          Reveal(
            delay: Duration(milliseconds: 60 * index),
            child: _TimelineTile(
              entry: entry,
              isLast: index == resume.timeline.length - 1,
            ),
          ),
      ],
    );

    final aside = Column(
      children: [
        const Reveal(child: _LanguagesCard()),
        const SizedBox(height: 16),
        Reveal(
          delay: const Duration(milliseconds: 80),
          child: const _ResumeCta(),
        ),
      ],
    );

    return SectionShell(
      kicker: S.experienceKicker,
      title: S.experienceTitle,
      background: context.palette.backgroundAlt,
      child: context.isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [timeline, const SizedBox(height: 28), aside],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 7, child: timeline),
                SizedBox(width: context.adaptive(mobile: 24.0, desktop: 56.0)),
                Expanded(flex: 5, child: aside),
              ],
            ),
    );
  }
}

class _TimelineTile extends StatelessWidget {
  const _TimelineTile({required this.entry, required this.isLast});

  final TimelineEntry entry;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final textTheme = Theme.of(context).textTheme;
    final accent = entry.isCurrent ? palette.accent : palette.textMuted;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: palette.surface,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: entry.isCurrent ? palette.accent : palette.border,
                  ),
                ),
                child: Icon(entry.kind.icon, size: 16, color: accent),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 1.5,
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    color: palette.border,
                  ),
                ),
            ],
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        context.t(entry.period),
                        style: textTheme.labelMedium?.copyWith(
                          color: palette.textMuted,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: palette.background.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: palette.border),
                        ),
                        child: Text(
                          context.t(entry.kind.label),
                          style: textTheme.bodySmall?.copyWith(fontSize: 11),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(context.t(entry.title), style: textTheme.titleLarge),
                  const SizedBox(height: 4),
                  if (!entry.org.isEmpty)
                    Text(
                      context.t(entry.org),
                      style: textTheme.titleSmall?.copyWith(
                        color: palette.accent,
                      ),
                    ),
                  if (!entry.description.isEmpty) ...[
                    const SizedBox(height: 10),
                    Text(
                      context.t(entry.description),
                      style: textTheme.bodyMedium?.copyWith(
                        color: entry.emphasizeDescription
                            ? palette.textPrimary
                            : null,
                        fontWeight: entry.emphasizeDescription
                            ? FontWeight.w600
                            : null,
                      ),
                    ),
                  ],
                  if (entry.bullets.isNotEmpty) const SizedBox(height: 12),
                  for (final bullet in entry.bullets)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 7),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 5,
                            height: 5,
                            margin: const EdgeInsets.only(top: 8, right: 11),
                            decoration: BoxDecoration(
                              color: palette.accent.withValues(alpha: 0.7),
                              shape: BoxShape.circle,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              context.t(bullet),
                              style: textTheme.bodyMedium,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LanguagesCard extends StatelessWidget {
  const _LanguagesCard();

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final textTheme = Theme.of(context).textTheme;

    return SurfaceCard(
      interactive: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.translate_rounded, size: 19, color: palette.accent),
              const SizedBox(width: 11),
              Text(context.t(S.languagesTitle), style: textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: 20),
          for (final (index, language) in resume.languages.indexed) ...[
            if (index > 0) const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: Text(
                    context.t(language.name),
                    style: textTheme.titleSmall,
                  ),
                ),
                Text(context.t(language.level), style: textTheme.bodySmall),
              ],
            ),
            if (!language.description.isEmpty) ...[
              const SizedBox(height: 8),
              Text(context.t(language.description), style: textTheme.bodySmall),
            ],
          ],
        ],
      ),
    );
  }
}

class _ResumeCta extends StatelessWidget {
  const _ResumeCta();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SurfaceCard(
      interactive: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.t(S.downloadPdfLong), style: textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(
            context.t(
              const L(
                'Кратко о навыках, проекте, образовании и службе — удобно '
                    'приложить к отклику.',
                'A concise summary of skills, projects, education and military '
                    'service — ready '
                    'to attach to an application.',
              ),
            ),
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: 18),
          const DownloadResumeButton(expanded: true),
        ],
      ),
    );
  }
}
