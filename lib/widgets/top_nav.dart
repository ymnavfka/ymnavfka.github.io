import 'dart:ui';

import 'package:flutter/material.dart';

import '../core/layout.dart';
import '../core/localization.dart';
import '../core/settings.dart';
import '../core/theme.dart';
import '../data/resume.dart';
import '../data/ui_strings.dart';
import 'app_button.dart';
import 'download_resume_button.dart';
import 'hover_builder.dart';

@immutable
class NavItem {
  const NavItem({required this.label, required this.onTap});

  final L label;
  final VoidCallback onTap;
}

/// Верхняя панель: прилипает к верху, на прокрутке проявляет фон
/// и подсвечивает активную секцию.
class TopNav extends StatelessWidget {
  const TopNav({
    required this.items,
    required this.activeIndex,
    required this.scrolled,
    required this.onLogoTap,
    required this.onMenuTap,
    super.key,
  });

  final List<NavItem> items;
  final int activeIndex;
  final bool scrolled;
  final VoidCallback onLogoTap;
  final VoidCallback onMenuTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final settings = SettingsScope.of(context);
    final isCompact = !context.isDesktop;

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          height: Layout.navHeight,
          decoration: BoxDecoration(
            color: palette.background.withValues(alpha: scrolled ? 0.82 : 0),
            border: Border(
              bottom: BorderSide(
                color: scrolled ? palette.border : Colors.transparent,
              ),
            ),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: Layout.horizontalPadding(context),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: Layout.maxContentWidth,
              ),
              child: Row(
                children: [
                  _Logo(onTap: onLogoTap),
                  const Spacer(),
                  if (!isCompact) ...[
                    for (final (index, item) in items.indexed)
                      _NavLink(
                        label: context.t(item.label),
                        active: index == activeIndex,
                        onTap: item.onTap,
                      ),
                    const SizedBox(width: 18),
                  ],
                  AppIconButton(
                    icon: settings.isDark
                        ? Icons.light_mode_outlined
                        : Icons.dark_mode_outlined,
                    tooltip: context.t(S.switchTheme),
                    onPressed: settings.toggleTheme,
                  ),
                  const SizedBox(width: 8),
                  AppIconButton(
                    icon: Icons.language_rounded,
                    label: settings.locale.other.short,
                    tooltip: context.t(S.switchLanguage),
                    onPressed: settings.toggleLocale,
                  ),
                  const SizedBox(width: 8),
                  if (isCompact)
                    AppIconButton(
                      icon: Icons.menu_rounded,
                      tooltip: context.t(S.menu),
                      onPressed: onMenuTap,
                    )
                  else
                    const DownloadResumeButton(compact: true),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final name = context.t(resume.name);
    final nameParts = name.split(' ').where((part) => part.isNotEmpty).toList();
    final initials = nameParts.isEmpty
        ? ''
        : '${nameParts.first[0]}${nameParts.last[0]}';

    return HoverBuilder(
      onTap: onTap,
      builder: (context, hovered) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              gradient: palette.accentGradient,
              borderRadius: BorderRadius.circular(10),
              boxShadow: hovered
                  ? [BoxShadow(color: palette.glow, blurRadius: 18)]
                  : null,
            ),
            child: Center(
              child: Text(
                initials,
                style: Theme.of(
                  context,
                ).textTheme.labelLarge?.copyWith(color: palette.accentContrast),
              ),
            ),
          ),
          const SizedBox(width: 12),
          if (!context.isMobile)
            Text(name, style: Theme.of(context).textTheme.titleMedium),
        ],
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  const _NavLink({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return HoverBuilder(
      onTap: onTap,
      builder: (context, hovered) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: active || hovered
                    ? palette.textPrimary
                    : palette.textSecondary,
              ),
            ),
            const SizedBox(height: 5),
            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              height: 2,
              width: active ? 18 : 0,
              decoration: BoxDecoration(
                gradient: palette.accentGradient,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Меню на узких экранах — открывается поверх страницы.
class MobileMenu extends StatelessWidget {
  const MobileMenu({
    required this.items,
    required this.activeIndex,
    required this.onClose,
    super.key,
  });

  final List<NavItem> items;
  final int activeIndex;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Material(
      color: palette.background,
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: Layout.horizontalPadding(context),
            vertical: 16,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: AppIconButton(
                  icon: Icons.close_rounded,
                  tooltip: context.t(S.close),
                  onPressed: onClose,
                ),
              ),
              const SizedBox(height: 24),
              for (final (index, item) in items.indexed)
                HoverBuilder(
                  onTap: () {
                    onClose();
                    item.onTap();
                  },
                  builder: (context, hovered) => Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      border: Border(bottom: BorderSide(color: palette.border)),
                    ),
                    child: Row(
                      children: [
                        Text(
                          '0${index + 1}',
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(color: palette.accent),
                        ),
                        const SizedBox(width: 16),
                        Text(
                          context.t(item.label),
                          style: Theme.of(context).textTheme.headlineSmall
                              ?.copyWith(
                                color: index == activeIndex
                                    ? palette.accent
                                    : palette.textPrimary,
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
              const Spacer(),
              const DownloadResumeButton(longLabel: true, expanded: true),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
