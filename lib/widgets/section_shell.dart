import 'package:flutter/material.dart';

import '../core/layout.dart';
import '../core/localization.dart';
import '../core/theme.dart';
import 'reveal.dart';

/// Общая обёртка секции: ограничение ширины, поля по бокам,
/// надзаголовок с чертой, заголовок и подзаголовок.
class SectionShell extends StatelessWidget {
  const SectionShell({
    required this.kicker,
    required this.title,
    required this.child,
    this.subtitle,
    this.background,
    super.key,
  });

  final L kicker;
  final L title;
  final L? subtitle;
  final Widget child;
  final Color? background;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final textTheme = Theme.of(context).textTheme;
    final spacing = Layout.sectionSpacing(context);

    return Container(
      width: double.infinity,
      color: background,
      padding: EdgeInsets.symmetric(
        vertical: spacing * 0.6,
        horizontal: Layout.horizontalPadding(context),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Layout.maxContentWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Reveal(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 24,
                          height: 2,
                          margin: const EdgeInsets.only(right: 12),
                          decoration: BoxDecoration(
                            gradient: palette.accentGradient,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        Text(
                          context.t(kicker).toUpperCase(),
                          style: textTheme.labelSmall?.copyWith(
                            color: palette.accent,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Text(
                      context.t(title),
                      style: context.isMobile
                          ? textTheme.headlineMedium
                          : textTheme.headlineLarge,
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 14),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 620),
                        child: Text(
                          context.t(subtitle!),
                          style: textTheme.bodyLarge,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              SizedBox(height: context.adaptive(mobile: 36.0, desktop: 56.0)),
              child,
            ],
          ),
        ),
      ),
    );
  }
}
