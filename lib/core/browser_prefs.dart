import 'package:flutter/material.dart';
import 'package:web/web.dart' as web;

import 'localization.dart';
import 'settings.dart';

const _localeKey = 'portfolio.locale';
const _themeKey = 'portfolio.theme';

/// Восстанавливает выбор языка и темы из localStorage. Если человек здесь
/// впервые — язык берётся из настроек браузера, тема тёмная.
AppSettings restoreSettings() {
  final storage = web.window.localStorage;
  final savedLocale = storage.getItem(_localeKey);
  final savedTheme = storage.getItem(_themeKey);

  final locale = savedLocale != null
      ? AppLocale.fromCode(savedLocale)
      : AppLocale.fromCode(
          WidgetsBinding.instance.platformDispatcher.locale.languageCode,
        );

  _applyDocumentLanguage(locale);

  return AppSettings(
    locale: locale,
    themeMode: switch (savedTheme) {
      'light' => ThemeMode.light,
      _ => ThemeMode.dark,
    },
    onChanged: (locale, themeMode) {
      storage
        ..setItem(_localeKey, locale.code)
        ..setItem(_themeKey, themeMode == ThemeMode.light ? 'light' : 'dark');
      _applyDocumentLanguage(locale);
    },
  );
}

/// Атрибут lang у страницы — по нему браузер понимает язык текста.
void _applyDocumentLanguage(AppLocale locale) =>
    web.document.documentElement?.setAttribute('lang', locale.code);
