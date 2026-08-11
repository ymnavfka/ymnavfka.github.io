import 'package:flutter/material.dart';

import '../core/layout.dart';
import '../core/localization.dart';
import '../core/theme.dart';
import '../data/resume.dart';
import '../data/resume_model.dart';
import '../data/ui_strings.dart';
import '../widgets/reveal.dart';
import '../widgets/section_shell.dart';
import '../widgets/surface_card.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    final paragraphs = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (index, paragraph) in resume.about.indexed)
          Reveal(
            delay: Duration(milliseconds: 60 * index),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Text(context.t(paragraph), style: textTheme.bodyLarge),
            ),
          ),
      ],
    );

    final facts = Column(
      children: [
        for (final (index, fact) in resume.facts.indexed)
          Reveal(
            delay: Duration(milliseconds: 60 * index),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _FactTile(fact: fact),
            ),
          ),
      ],
    );

    return SectionShell(
      kicker: S.aboutKicker,
      title: S.aboutTitle,
      child: context.isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [paragraphs, const SizedBox(height: 20), facts],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 7, child: paragraphs),
                SizedBox(width: context.adaptive(mobile: 24.0, desktop: 56.0)),
                Expanded(flex: 5, child: facts),
              ],
            ),
    );
  }
}

class _FactTile extends StatelessWidget {
  const _FactTile({required this.fact});

  final Fact fact;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final textTheme = Theme.of(context).textTheme;

    return SurfaceCard(
      interactive: false,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      borderRadius: 16,
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: palette.accent.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(fact.icon, size: 19, color: palette.accent),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.t(fact.label),
                  style: textTheme.bodySmall?.copyWith(
                    color: palette.textMuted,
                  ),
                ),
                const SizedBox(height: 3),
                Text(context.t(fact.value), style: textTheme.titleMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
