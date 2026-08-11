import 'package:flutter/material.dart';

import '../core/theme.dart';
import 'hover_builder.dart';

/// Базовая карточка: мягкая подложка, тонкая рамка и лёгкий подъём
/// при наведении курсора.
class SurfaceCard extends StatelessWidget {
  const SurfaceCard({
    required this.child,
    this.padding = const EdgeInsets.all(24),
    this.onTap,
    this.interactive = true,
    this.accent,
    this.borderRadius = 20,
    super.key,
  });

  final Widget child;
  final EdgeInsets padding;
  final VoidCallback? onTap;

  /// Реагирует ли карточка на наведение курсора.
  final bool interactive;

  /// Цвет свечения по краю — для акцентных карточек.
  final Color? accent;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return HoverBuilder(
      onTap: onTap,
      builder: (context, hovered) {
        final active = hovered && interactive;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          transform: Matrix4.translationValues(0, active ? -4 : 0, 0),
          padding: padding,
          decoration: BoxDecoration(
            color: active ? palette.surfaceHover : palette.surface,
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(
              color: active
                  ? (accent ?? palette.accent).withValues(alpha: 0.45)
                  : palette.border,
            ),
            boxShadow: [
              BoxShadow(
                color: active
                    ? (accent ?? palette.accent).withValues(alpha: 0.12)
                    : Colors.black.withValues(alpha: 0.05),
                blurRadius: active ? 32 : 18,
                offset: Offset(0, active ? 12 : 6),
              ),
            ],
          ),
          child: child,
        );
      },
    );
  }
}

/// Небольшая метка с текстом — стек технологий, статусы, факты.
class TagChip extends StatelessWidget {
  const TagChip({
    required this.label,
    this.icon,
    this.color,
    this.filled = false,
    super.key,
  });

  final String label;
  final IconData? icon;
  final Color? color;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final tint = color ?? palette.textSecondary;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: filled
            ? tint.withValues(alpha: 0.12)
            : palette.background.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(9),
        border: Border.all(
          color: filled ? tint.withValues(alpha: 0.35) : palette.border,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: filled ? tint : palette.textMuted),
            const SizedBox(width: 6),
          ],
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: filled ? tint : palette.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
