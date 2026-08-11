import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/link.dart';
import '../core/localization.dart';
import '../core/theme.dart';
import '../data/resume_model.dart';
import 'hover_builder.dart';

/// Иконка контакта: либо фирменный SVG (GitHub, Telegram, VK),
/// либо иконка из Material.
class ContactGlyph extends StatelessWidget {
  const ContactGlyph({
    required this.contact,
    required this.color,
    this.size = 18,
    super.key,
  });

  final ContactLink contact;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    final asset = contact.svgAsset;
    if (asset == null) {
      return Icon(contact.icon ?? Icons.link_rounded, size: size, color: color);
    }
    return SvgPicture.asset(
      asset,
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
    );
  }
}

/// Ряд круглых кнопок со ссылками на профили.
class ContactIconRow extends StatelessWidget {
  const ContactIconRow({required this.contacts, this.alignment, super.key});

  final List<ContactLink> contacts;
  final WrapAlignment? alignment;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      alignment: alignment ?? WrapAlignment.start,
      children: [
        for (final contact in contacts)
          Tooltip(
            message: '${context.t(contact.label)} · ${contact.value}',
            child: HoverBuilder(
              onTap: () => openLink(contact.url),
              builder: (context, hovered) => AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 44,
                height: 44,
                transform: Matrix4.translationValues(0, hovered ? -3 : 0, 0),
                decoration: BoxDecoration(
                  color: hovered ? palette.surfaceHover : palette.surface,
                  borderRadius: BorderRadius.circular(13),
                  border: Border.all(
                    color: hovered ? palette.accent : palette.border,
                  ),
                ),
                child: Center(
                  child: ContactGlyph(
                    contact: contact,
                    color: hovered ? palette.accent : palette.textSecondary,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
