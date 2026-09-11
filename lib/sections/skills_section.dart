import 'package:flutter/material.dart';

import '../core/layout.dart';
import '../core/localization.dart';
import '../core/theme.dart';
import '../data/resume.dart';
import '../data/resume_model.dart';
import '../data/ui_strings.dart';
import '../widgets/responsive_grid.dart';
import '../widgets/reveal.dart';
import '../widgets/section_shell.dart';
import '../widgets/surface_card.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionShell(
      kicker: S.skillsKicker,
      title: S.skillsTitle,
      subtitle: S.skillsSubtitle,
      background: context.palette.backgroundAlt,
      child: ResponsiveGrid(
        columns: context.adaptive(mobile: 1, tablet: 2, desktop: 2),
        spacing: 16,
        runSpacing: 16,
        children: [
          for (final (index, group) in resume.skillGroups.indexed)
            Reveal(
              delay: Duration(milliseconds: 50 * index),
              child: _SkillCard(group: group),
            ),
        ],
      ),
    );
  }
}

class _SkillCard extends StatelessWidget {
  const _SkillCard({required this.group});

  final SkillGroup group;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return SurfaceCard(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(group.icon, size: 19, color: palette.accent),
              const SizedBox(width: 11),
              Expanded(
                child: Text(
                  context.t(group.title),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final skill in group.skills)
                TagChip(label: context.t(skill)),
            ],
          ),
        ],
      ),
    );
  }
}
