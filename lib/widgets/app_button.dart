import 'package:flutter/material.dart';

import '../core/theme.dart';
import 'hover_builder.dart';

enum AppButtonVariant { primary, outlined, ghost }

/// Кнопка сайта: три варианта оформления, реакция на наведение,
/// поддержка выключенного состояния с подсказкой.
class AppButton extends StatelessWidget {
  const AppButton({
    required this.label,
    this.onPressed,
    this.icon,
    this.variant = AppButtonVariant.primary,
    this.disabledHint,
    this.compact = false,
    this.expanded = false,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final AppButtonVariant variant;
  final String? disabledHint;
  final bool compact;
  final bool expanded;

  bool get _enabled => onPressed != null;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final isPrimary = variant == AppButtonVariant.primary;

    Widget button = HoverBuilder(
      onTap: onPressed,
      cursor: _enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      builder: (context, hovered) {
        final active = hovered && _enabled;

        final Color background = switch (variant) {
          AppButtonVariant.primary => palette.accent,
          AppButtonVariant.outlined =>
            active ? palette.surfaceHover : Colors.transparent,
          AppButtonVariant.ghost =>
            active ? palette.surfaceHover : Colors.transparent,
        };

        // Выключенная кнопка не должна выглядеть сломанной: она остаётся
        // читаемой и подсвечена акцентом — это «скоро будет», а не «ошибка».
        final Color foreground = !_enabled
            ? palette.accent.withValues(alpha: 0.75)
            : isPrimary
            ? palette.accentContrast
            : active
            ? palette.textPrimary
            : palette.textSecondary;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          transform: Matrix4.translationValues(0, active ? -2 : 0, 0),
          padding: EdgeInsets.symmetric(
            horizontal: compact ? 16 : 22,
            vertical: compact ? 10 : 15,
          ),
          decoration: BoxDecoration(
            color: _enabled
                ? background
                : palette.accent.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: !_enabled
                  ? palette.accent.withValues(alpha: 0.32)
                  : switch (variant) {
                      AppButtonVariant.primary => Colors.transparent,
                      _ => active ? palette.borderStrong : palette.border,
                    },
            ),
            boxShadow: isPrimary && _enabled
                ? [
                    BoxShadow(
                      color: palette.glow,
                      blurRadius: active ? 28 : 16,
                      offset: Offset(0, active ? 10 : 6),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisSize: expanded ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, size: compact ? 16 : 18, color: foreground),
                const SizedBox(width: 9),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: foreground,
                    fontSize: compact ? 13 : 14.5,
                  ),
                ),
              ),
              if (!_enabled && disabledHint != null) ...[
                const SizedBox(width: 8),
                Icon(
                  Icons.info_outline_rounded,
                  size: compact ? 14 : 15,
                  color: foreground,
                ),
              ],
            ],
          ),
        );
      },
    );

    if (!_enabled && disabledHint != null) {
      button = Tooltip(message: disabledHint!, child: button);
    }
    return button;
  }
}

/// Квадратная кнопка-иконка для шапки (тема, язык, меню).
class AppIconButton extends StatelessWidget {
  const AppIconButton({
    required this.icon,
    required this.onPressed,
    this.tooltip,
    this.label,
    super.key,
  });

  final IconData icon;
  final VoidCallback onPressed;
  final String? tooltip;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    final button = HoverBuilder(
      onTap: onPressed,
      builder: (context, hovered) => AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        height: 40,
        padding: EdgeInsets.symmetric(horizontal: label == null ? 0 : 12),
        width: label == null ? 40 : null,
        decoration: BoxDecoration(
          color: hovered ? palette.surfaceHover : Colors.transparent,
          borderRadius: BorderRadius.circular(11),
          border: Border.all(
            color: hovered ? palette.borderStrong : palette.border,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18,
              color: hovered ? palette.textPrimary : palette.textSecondary,
            ),
            if (label != null) ...[
              const SizedBox(width: 7),
              Text(
                label!,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: hovered ? palette.textPrimary : palette.textSecondary,
                ),
              ),
            ],
          ],
        ),
      ),
    );

    return tooltip == null ? button : Tooltip(message: tooltip!, child: button);
  }
}
