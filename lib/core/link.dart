import 'dart:js_interop';

import 'package:flutter/services.dart';
import 'package:web/web.dart' as web;

/// Открывает ссылку в новой вкладке. Почтовые ссылки открываются в текущей,
/// иначе браузер оставляет пустую вкладку.
void openLink(String url) {
  if (url.isEmpty) return;
  final isMail = url.startsWith('mailto:') || url.startsWith('tel:');
  web.window.open(url, isMail ? '_self' : '_blank');
}

Future<void> copyToClipboard(String value) =>
    Clipboard.setData(ClipboardData(text: value));

/// Скачивание файла из памяти — используется для сгенерированного PDF.
void downloadBytes(List<int> bytes, String fileName, String mimeType) {
  final blob = web.Blob(
    <JSAny>[Uint8List.fromList(bytes).toJS].toJS,
    web.BlobPropertyBag(type: mimeType),
  );
  final url = web.URL.createObjectURL(blob);
  final anchor = web.document.createElement('a') as web.HTMLAnchorElement
    ..href = url
    ..download = fileName
    ..style.display = 'none';

  web.document.body!.appendChild(anchor);
  anchor.click();
  anchor.remove();
  web.URL.revokeObjectURL(url);
}
