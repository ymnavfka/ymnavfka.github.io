import 'package:flutter/material.dart';

import '../core/layout.dart';
import '../core/link.dart';
import '../core/localization.dart';
import '../core/theme.dart';
import '../data/resume.dart';
import '../data/resume_model.dart';
import '../data/ui_strings.dart';
import '../widgets/contact_icons.dart';
import '../widgets/download_resume_button.dart';
import '../widgets/hover_builder.dart';
import '../widgets/responsive_grid.dart';
import '../widgets/reveal.dart';
import '../widgets/section_shell.dart';
import '../widgets/surface_card.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionShell(
      kicker: S.contactsKicker,
      title: S.contactsTitle,
      subtitle: S.contactsSubtitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ResponsiveGrid(
            columns: context.adaptive(mobile: 1, desktop: 2),
            children: [
              for (final (index, contact) in resume.contacts.indexed)
                Reveal(
                  delay: Duration(milliseconds: 50 * index),
                  child: _ContactCard(contact: contact),
                ),
            ],
          ),
          const SizedBox(height: 32),
          Reveal(
            child: Align(
              alignment: Alignment.centerLeft,
              child: const DownloadResumeButton(longLabel: true),
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactCard extends StatefulWidget {
  const _ContactCard({required this.contact});

  final ContactLink contact;

  @override
  State<_ContactCard> createState() => _ContactCardState();
}

class _ContactCardState extends State<_ContactCard> {
  bool _copied = false;

  Future<void> _copy() async {
    await copyToClipboard(widget.contact.value);
    if (!mounted) return;
    setState(() => _copied = true);
    await Future<void>.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => _copied = false);
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final textTheme = Theme.of(context).textTheme;

    return SurfaceCard(
      onTap: () => openLink(widget.contact.url),
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 20),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: palette.accent.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: ContactGlyph(
                contact: widget.contact,
                color: palette.accent,
                size: 19,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.t(widget.contact.label),
                  style: textTheme.bodySmall,
                ),
                const SizedBox(height: 3),
                Text(
                  widget.contact.value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleSmall,
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Tooltip(
            message: context.t(_copied ? S.copied : S.copy),
            child: HoverBuilder(
              onTap: _copy,
              builder: (context, hovered) => AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: hovered ? palette.background : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: _copied ? palette.success : palette.border,
                  ),
                ),
                child: Icon(
                  _copied ? Icons.check_rounded : Icons.copy_rounded,
                  size: 15,
                  color: _copied ? palette.success : palette.textMuted,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
