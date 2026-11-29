import 'dart:typed_data';

import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../core/localization.dart';
import '../data/resume.dart';
import '../data/ui_strings.dart';

/// Сборка PDF-резюме из тех же данных, что показывает сайт:
/// правишь `resume.dart` — меняется и страница, и файл.
abstract final class ResumePdf {
  static const _ink = PdfColor.fromInt(0xFF1A1C22);
  static const _muted = PdfColor.fromInt(0xFF5C6270);
  static const _accent = PdfColor.fromInt(0xFFB25C05);
  static const _line = PdfColor.fromInt(0xFFDDDCD7);

  static pw.Font? _regular;
  static pw.Font? _medium;
  static pw.Font? _semiBold;
  static pw.Font? _bold;

  static Future<void> _loadAssets() async {
    if (_regular != null) return;

    Future<pw.Font> font(String name) async =>
        pw.Font.ttf(await rootBundle.load('assets/fonts/$name.ttf'));

    _regular = await font('Inter_400Regular');
    _medium = await font('Inter_500Medium');
    _semiBold = await font('Inter_600SemiBold');
    _bold = await font('Inter_700Bold');
  }

  static Future<Uint8List> build(AppLocale locale) async {
    await _loadAssets();

    String tr(L text) => text(locale);

    final document = pw.Document(
      title: '${tr(resume.name)} — ${tr(S.pdfFileName)}',
      author: tr(resume.name),
      creator: 'ymnavfka.github.io',
    );

    document.addPage(
      pw.MultiPage(
        pageTheme: pw.PageTheme(
          pageFormat: PdfPageFormat.a4,
          margin: const pw.EdgeInsets.fromLTRB(38, 38, 38, 34),
          theme: pw.ThemeData.withFont(
            base: _regular!,
            bold: _bold!,
            italic: _regular!,
          ),
        ),
        header: (context) => context.pageNumber == 1
            ? pw.SizedBox()
            : pw.Container(
                margin: const pw.EdgeInsets.only(bottom: 16),
                child: pw.Text(
                  tr(resume.name),
                  style: _style(_semiBold!, 10, _muted),
                ),
              ),
        footer: (context) => pw.Container(
          alignment: pw.Alignment.centerRight,
          margin: const pw.EdgeInsets.only(top: 12),
          child: pw.Text(
            '${resume.siteUrl}   ·   ${context.pageNumber}/${context.pagesCount}',
            style: _style(_regular!, 8.5, _muted),
          ),
        ),
        build: (context) => [
          _header(tr),
          ..._section(tr(S.pdfExperience), _timeline(tr)),
          ..._section(tr(S.pdfLanguages), _languages(tr)),
          ..._section(tr(S.pdfProfile), _profile(tr)),
          ..._section(tr(S.pdfSkills), _skills(tr)),
          ..._section(tr(S.pdfProjects), _projects(tr)),
        ],
      ),
    );

    return document.save();
  }

  static pw.TextStyle _style(
    pw.Font font,
    double size,
    PdfColor color, {
    double height = 1.35,
    double letterSpacing = 0,
  }) => pw.TextStyle(
    font: font,
    fontSize: size,
    color: color,
    height: height,
    letterSpacing: letterSpacing,
  );

  static pw.Widget _header(String Function(L) tr) {
    return pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Expanded(
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.center,
                children: [
                  pw.Flexible(
                    child: pw.Text(
                      tr(resume.name),
                      style: _style(_bold!, 23, _ink, height: 1.1),
                    ),
                  ),
                  pw.SizedBox(width: 8),
                  pw.Text(
                    tr(resume.birthYear),
                    style: _style(_regular!, 9.5, _muted),
                  ),
                ],
              ),
              pw.SizedBox(height: 4),
              pw.Text(tr(resume.role), style: _style(_medium!, 12.5, _accent)),
              pw.SizedBox(height: 9),
              pw.Wrap(
                spacing: 10,
                runSpacing: 3,
                children: [
                  pw.Text(
                    tr(resume.location),
                    style: _style(_regular!, 9.5, _muted),
                  ),
                  for (final contact in resume.primaryContacts)
                    pw.UrlLink(
                      destination: contact.url,
                      child: pw.Text(
                        contact.value,
                        style: _style(_regular!, 9.5, _muted),
                      ),
                    ),
                  pw.UrlLink(
                    destination: resume.siteUrl,
                    child: pw.Text(
                      resume.siteUrl,
                      style: _style(_regular!, 9.5, _muted),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  static List<pw.Widget> _section(String title, List<pw.Widget> children) => [
    pw.SizedBox(height: 16),
    pw.Container(
      padding: const pw.EdgeInsets.only(bottom: 5),
      decoration: const pw.BoxDecoration(
        border: pw.Border(bottom: pw.BorderSide(color: _line, width: 0.8)),
      ),
      width: double.infinity,
      child: pw.Text(
        title.toUpperCase(),
        style: _style(_semiBold!, 10, _accent, letterSpacing: 1.1),
      ),
    ),
    pw.SizedBox(height: 10),
    ...children,
  ];

  static List<pw.Widget> _profile(String Function(L) tr) => [
    pw.Text(tr(resume.tagline), style: _style(_regular!, 10, _ink)),
  ];

  static List<pw.Widget> _skills(String Function(L) tr) => [
    for (final group in resume.skillGroups)
      pw.Padding(
        padding: const pw.EdgeInsets.only(bottom: 5),
        child: pw.RichText(
          text: pw.TextSpan(
            children: [
              pw.TextSpan(
                text: '${tr(group.title)}: ',
                style: _style(_semiBold!, 10, _ink),
              ),
              pw.TextSpan(
                text: group.skills.map(tr).join(', '),
                style: _style(_regular!, 10, _ink),
              ),
            ],
          ),
        ),
      ),
  ];

  static List<pw.Widget> _timeline(String Function(L) tr) => [
    for (final entry in resume.timeline)
      pw.Padding(
        padding: const pw.EdgeInsets.only(bottom: 11),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Expanded(
                  child: pw.Text(
                    tr(entry.title),
                    style: _style(_semiBold!, 10.5, _ink),
                  ),
                ),
                pw.Text(tr(entry.period), style: _style(_medium!, 9.5, _muted)),
              ],
            ),
            pw.SizedBox(height: 2),
            if (!entry.org.isEmpty)
              pw.Text(tr(entry.org), style: _style(_regular!, 9.5, _accent)),
            if (!entry.description.isEmpty) ...[
              pw.SizedBox(height: 4),
              pw.Text(
                tr(entry.description),
                style: _style(
                  entry.emphasizeDescription ? _semiBold! : _regular!,
                  9.5,
                  entry.emphasizeDescription ? _ink : _muted,
                  height: 1.45,
                ),
              ),
            ],
            if (entry.bullets.isNotEmpty) pw.SizedBox(height: 4),
            for (final bullet in entry.bullets) _bullet(tr(bullet)),
          ],
        ),
      ),
  ];

  static List<pw.Widget> _projects(String Function(L) tr) => [
    for (final project in resume.projects)
      pw.Padding(
        padding: const pw.EdgeInsets.only(bottom: 12),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Expanded(
                  child: pw.Text(
                    project.name,
                    style: _style(_semiBold!, 10.5, _ink),
                  ),
                ),
                pw.Text(
                  '${tr(project.status.label)} · ${project.year}',
                  style: _style(_medium!, 9.5, _muted),
                ),
              ],
            ),
            pw.SizedBox(height: 3),
            pw.Text(
              tr(project.tagline),
              style: _style(_regular!, 9.5, _muted, height: 1.45),
            ),
            pw.SizedBox(height: 5),
            for (final highlight in project.highlights) _bullet(tr(highlight)),
            pw.SizedBox(height: 4),
            pw.Text(
              '${tr(S.techStack)}: ${project.tech.join(', ')}',
              style: _style(_regular!, 9.5, _ink, height: 1.4),
            ),
            for (final link in project.links.where(
              (l) => l.enabled && l.url.isNotEmpty,
            ))
              pw.UrlLink(
                destination: link.url,
                child: pw.Text(
                  '${tr(link.label)}: ${link.url}',
                  style: _style(_regular!, 9, _accent),
                ),
              ),
          ],
        ),
      ),
  ];

  static List<pw.Widget> _languages(String Function(L) tr) => [
    for (final language in resume.languages)
      pw.Padding(
        padding: const pw.EdgeInsets.only(bottom: 5),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              '${tr(language.name)} — ${tr(language.level)}',
              style: _style(_regular!, 10, _ink),
            ),
            if (!language.description.isEmpty)
              pw.Text(
                tr(language.description),
                style: _style(_regular!, 9.5, _muted),
              ),
          ],
        ),
      ),
  ];

  static pw.Widget _bullet(String text) => pw.Padding(
    padding: const pw.EdgeInsets.only(bottom: 2.5, left: 2),
    child: pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Container(
          width: 3,
          height: 3,
          margin: const pw.EdgeInsets.only(top: 5, right: 7),
          decoration: const pw.BoxDecoration(
            color: _accent,
            shape: pw.BoxShape.circle,
          ),
        ),
        pw.Expanded(
          child: pw.Text(
            text,
            style: _style(_regular!, 9.5, _muted, height: 1.4),
          ),
        ),
      ],
    ),
  );
}

/// Имя файла, под которым резюме сохранится у работодателя.
String resumeFileName(AppLocale locale) =>
    '${resume.name(locale).replaceAll(' ', '_')}_'
    '${S.pdfFileName(locale)}.pdf';
