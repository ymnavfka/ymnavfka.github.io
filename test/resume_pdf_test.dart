import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio/core/localization.dart';
import 'package:portfolio/pdf/resume_pdf.dart';

/// Проверяет, что PDF-резюме собирается на обоих языках.
/// Готовые файлы остаются в build/ — их можно открыть и посмотреть глазами.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final locale in AppLocale.values) {
    test('резюме собирается в PDF (${locale.code})', () async {
      final bytes = await ResumePdf.build(locale);

      expect(bytes.length, greaterThan(20000));
      expect(String.fromCharCodes(bytes.take(5)), '%PDF-');

      final file = File('build/resume_${locale.code}.pdf');
      file.parent.createSync(recursive: true);
      file.writeAsBytesSync(bytes);
    });
  }
}
