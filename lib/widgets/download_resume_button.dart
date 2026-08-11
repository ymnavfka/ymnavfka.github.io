import 'package:flutter/material.dart';

import '../core/link.dart';
import '../core/localization.dart';
import '../core/theme.dart';
import '../data/ui_strings.dart';
import '../pdf/resume_pdf.dart';
import 'app_button.dart';

/// Кнопка «Резюме в PDF»: собирает файл на лету из данных сайта
/// и отдаёт его браузеру.
class DownloadResumeButton extends StatefulWidget {
  const DownloadResumeButton({
    this.compact = false,
    this.variant = AppButtonVariant.primary,
    this.longLabel = false,
    this.expanded = false,
    super.key,
  });

  final bool compact;
  final AppButtonVariant variant;
  final bool longLabel;
  final bool expanded;

  @override
  State<DownloadResumeButton> createState() => _DownloadResumeButtonState();
}

class _DownloadResumeButtonState extends State<DownloadResumeButton> {
  bool _busy = false;

  Future<void> _download() async {
    if (_busy) return;
    setState(() => _busy = true);

    final locale = context.locale;
    final messenger = ScaffoldMessenger.of(context);
    final palette = context.palette;

    try {
      final bytes = await ResumePdf.build(locale);
      downloadBytes(bytes, resumeFileName(locale), 'application/pdf');
      if (!mounted) return;
      _showMessage(messenger, palette, S.pdfReady(locale), palette.success);
    } catch (_) {
      if (!mounted) return;
      _showMessage(messenger, palette, S.pdfFailed(locale), palette.accent);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _showMessage(
    ScaffoldMessengerState messenger,
    AppPalette palette,
    String message,
    Color accent,
  ) {
    messenger
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          width: 340,
          backgroundColor: palette.surfaceHover,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: palette.borderStrong),
          ),
          content: Text(
            message,
            style: TextStyle(fontFamily: 'Inter', fontSize: 14, color: accent),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final label = _busy
        ? S.pdfPreparing
        : widget.longLabel
        ? S.downloadPdfLong
        : S.downloadPdf;

    return AppButton(
      label: context.t(label),
      icon: _busy ? Icons.hourglass_top_rounded : Icons.download_rounded,
      variant: widget.variant,
      compact: widget.compact,
      expanded: widget.expanded,
      onPressed: _busy ? null : _download,
    );
  }
}
