import 'package:flutter/material.dart';

import '../core/layout.dart';
import '../core/link.dart';
import '../core/localization.dart';
import '../core/theme.dart';
import '../data/resume.dart';
import '../data/resume_model.dart';
import '../data/ui_strings.dart';
import '../widgets/app_button.dart';
import '../widgets/reveal.dart';
import '../widgets/section_shell.dart';
import '../widgets/surface_card.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionShell(
      kicker: S.projectsKicker,
      title: S.projectsTitle,
      subtitle: S.projectsSubtitle,
      child: Column(
        children: [
          for (final (index, project) in resume.projects.indexed)
            Reveal(
              delay: Duration(milliseconds: 60 * index),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 28),
                child: _ProjectCard(project: project),
              ),
            ),
        ],
      ),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;

    return SurfaceCard(
      interactive: false,
      accent: project.accent,
      borderRadius: 24,
      padding: EdgeInsets.all(isMobile ? 22 : 34),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Header(project: project),
          SizedBox(height: isMobile ? 24 : 30),
          if (project.screenshots.isEmpty && project.stats.isEmpty)
            _Details(project: project)
          else if (isMobile)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Details(project: project),
                const SizedBox(height: 32),
                _Showcase(project: project),
              ],
            )
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 6, child: _Details(project: project)),
                const SizedBox(width: 40),
                Expanded(flex: 5, child: _Showcase(project: project)),
              ],
            ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final textTheme = Theme.of(context).textTheme;
    final accent = project.accent ?? palette.accent;

    final title = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(project.name, style: textTheme.headlineSmall),
        const SizedBox(height: 6),
        Text(context.t(project.tagline), style: textTheme.bodyMedium),
      ],
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (project.iconAsset != null) ...[
          Container(
            width: 62,
            height: 62,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: palette.border),
              boxShadow: [
                BoxShadow(
                  color: accent.withValues(alpha: 0.25),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            clipBehavior: Clip.antiAlias,
            child: Image.asset(project.iconAsset!, fit: BoxFit.cover),
          ),
          const SizedBox(width: 18),
        ],
        Expanded(child: title),
        if (!context.isMobile) ...[
          const SizedBox(width: 16),
          TagChip(
            label: context.t(project.status.label),
            icon: project.status.icon,
            color: accent,
            filled: true,
          ),
        ],
      ],
    );
  }
}

class _Details extends StatelessWidget {
  const _Details({required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final textTheme = Theme.of(context).textTheme;
    final accent = project.accent ?? palette.accent;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (context.isMobile) ...[
          TagChip(
            label: context.t(project.status.label),
            icon: project.status.icon,
            color: accent,
            filled: true,
          ),
          const SizedBox(height: 20),
        ],
        Text(context.t(project.description), style: textTheme.bodyLarge),
        const SizedBox(height: 26),
        Text(
          context.t(S.keyFeatures).toUpperCase(),
          style: textTheme.labelSmall?.copyWith(color: palette.textMuted),
        ),
        const SizedBox(height: 14),
        for (final highlight in project.highlights)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 3),
                  child: Icon(
                    Icons.check_circle_outline_rounded,
                    size: 17,
                    color: accent,
                  ),
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Text(
                    context.t(highlight),
                    style: textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 22),
        Text(
          context.t(S.techStack).toUpperCase(),
          style: textTheme.labelSmall?.copyWith(color: palette.textMuted),
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [for (final tech in project.tech) TagChip(label: tech)],
        ),
        const SizedBox(height: 30),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            for (final link in project.links)
              AppButton(
                label: context.t(link.label),
                icon: link.icon,
                variant: link.isPrimary
                    ? AppButtonVariant.primary
                    : AppButtonVariant.outlined,
                disabledHint: link.disabledHint == null
                    ? null
                    : context.t(link.disabledHint!),
                onPressed: link.enabled && link.url.isNotEmpty
                    ? () => openLink(link.url)
                    : null,
              ),
          ],
        ),
        // Пояснение к неактивной кнопке — на телефоне подсказки при
        // наведении не видно, поэтому текст показывается прямо на странице.
        for (final hint
            in project.links
                .where((link) => !link.enabled && link.disabledHint != null)
                .map((link) => link.disabledHint!))
          Padding(
            padding: const EdgeInsets.only(top: 14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Icon(
                    Icons.info_outline_rounded,
                    size: 15,
                    color: palette.textMuted,
                  ),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(context.t(hint), style: textTheme.bodySmall),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// Правая часть карточки: макеты телефонов и цифры о проекте.
class _Showcase extends StatelessWidget {
  const _Showcase({required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final accent = project.accent ?? palette.accent;

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                accent.withValues(alpha: 0.16),
                accent.withValues(alpha: 0.02),
              ],
            ),
            border: Border.all(color: palette.border),
          ),
          child: project.screenshots.isEmpty
              ? const _PhoneFrame()
              : SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      for (final shot in project.screenshots)
                        Padding(
                          padding: const EdgeInsets.only(right: 14),
                          child: _PhoneFrame(imageAsset: shot),
                        ),
                    ],
                  ),
                ),
        ),
        if (project.stats.isNotEmpty) ...[
          const SizedBox(height: 20),
          Row(
            children: [
              for (final (index, stat) in project.stats.indexed) ...[
                if (index > 0) const SizedBox(width: 12),
                Expanded(
                  child: _StatTile(stat: stat, accent: accent),
                ),
              ],
            ],
          ),
        ],
      ],
    );
  }
}

class _PhoneFrame extends StatelessWidget {
  const _PhoneFrame({this.imageAsset});

  final String? imageAsset;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      width: 208,
      height: 420,
      decoration: BoxDecoration(
        color: palette.background,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: palette.borderStrong, width: 1.4),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.22),
            blurRadius: 30,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      padding: const EdgeInsets.all(7),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: imageAsset != null
            ? Image.asset(imageAsset!, fit: BoxFit.cover)
            : Container(
                color: palette.surface,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.photo_camera_back_outlined,
                      size: 30,
                      color: palette.textMuted,
                    ),
                    const SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Text(
                        context.t(S.screenshotsSoon),
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.stat, required this.accent});

  final ProjectStat stat;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      decoration: BoxDecoration(
        color: palette.background.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: palette.border),
      ),
      child: Column(
        children: [
          Text(
            stat.value,
            style: textTheme.titleLarge?.copyWith(color: accent),
          ),
          const SizedBox(height: 4),
          Text(
            context.t(stat.label),
            textAlign: TextAlign.center,
            style: textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
