import 'package:flutter/material.dart';

import '../core/layout.dart';
import '../core/link.dart';
import '../core/localization.dart';
import '../core/theme.dart';
import '../data/resume.dart';
import '../data/ui_strings.dart';
import '../widgets/contact_icons.dart';
import '../widgets/hover_builder.dart';

class SiteFooter extends StatelessWidget {
  const SiteFooter({required this.onBackToTop, super.key});

  final VoidCallback onBackToTop;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final textTheme = Theme.of(context).textTheme;

    final left = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.t(resume.name), style: textTheme.titleMedium),
        const SizedBox(height: 6),
        Text(
          '${context.t(resume.role)} · ${context.t(resume.location)}',
          style: textTheme.bodySmall,
        ),
        const SizedBox(height: 14),
        HoverBuilder(
          onTap: () =>
              openLink('https://github.com/ymnavfka/ymnavfka.github.io'),
          builder: (context, hovered) => Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.flutter_dash_rounded,
                size: 15,
                color: hovered ? palette.accent : palette.textMuted,
              ),
              const SizedBox(width: 8),
              Text(
                context.t(S.builtWith),
                style: textTheme.bodySmall?.copyWith(
                  color: hovered ? palette.accent : palette.textMuted,
                  decoration: hovered ? TextDecoration.underline : null,
                ),
              ),
            ],
          ),
        ),
      ],
    );

    final right = Column(
      crossAxisAlignment: context.isMobile
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.end,
      children: [
        ContactIconRow(
          contacts: resume.contacts.where((c) => c.showInHeader).toList(),
        ),
        const SizedBox(height: 16),
        HoverBuilder(
          onTap: onBackToTop,
          builder: (context, hovered) => Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('© ${DateTime.now().year}', style: textTheme.bodySmall),
              const SizedBox(width: 14),
              Icon(
                Icons.arrow_upward_rounded,
                size: 15,
                color: hovered ? palette.accent : palette.textMuted,
              ),
            ],
          ),
        ),
      ],
    );

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: 40,
        horizontal: Layout.horizontalPadding(context),
      ),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: palette.border)),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Layout.maxContentWidth),
          child: context.isMobile
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [left, const SizedBox(height: 28), right],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: left),
                    const SizedBox(width: 32),
                    right,
                  ],
                ),
        ),
      ),
    );
  }
}
