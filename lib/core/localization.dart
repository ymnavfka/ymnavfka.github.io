import 'package:flutter/widgets.dart';

import 'settings.dart';

/// Языки, поддерживаемые сайтом.
enum AppLocale {
  ru('ru', 'RU', 'Русский'),
  en('en', 'EN', 'English');

  const AppLocale(this.code, this.short, this.title);

  final String code;
  final String short;
  final String title;

  AppLocale get other => this == AppLocale.ru ? AppLocale.en : AppLocale.ru;

  static AppLocale fromCode(String? code) =>
      code == 'en' ? AppLocale.en : AppLocale.ru;
}

/// Строка в двух языках. Весь текст сайта хранится в таком виде,
/// поэтому переводы всегда лежат рядом друг с другом.
@immutable
class L {
  const L(this.ru, this.en);

  final String ru;
  final String en;

  String call(AppLocale locale) => switch (locale) {
    AppLocale.ru => ru,
    AppLocale.en => en,
  };

  bool get isEmpty => ru.isEmpty && en.isEmpty;
}

extension LocalizedContext on BuildContext {
  AppLocale get locale => SettingsScope.of(this).locale;

  /// Короткий способ достать нужный перевод: `context.t(resume.role)`.
  String t(L text) => text(locale);
}
