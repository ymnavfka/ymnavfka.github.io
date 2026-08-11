import 'package:flutter/material.dart';

import 'localization.dart';

/// Куда сохранять выбор пользователя. Реализация живёт в `browser_prefs.dart`,
/// чтобы сами настройки не зависели от браузерного API.
typedef SettingsWriter = void Function(AppLocale locale, ThemeMode themeMode);

/// Язык и тема оформления сайта.
class AppSettings extends ChangeNotifier {
  AppSettings({
    AppLocale locale = AppLocale.ru,
    ThemeMode themeMode = ThemeMode.dark,
    SettingsWriter? onChanged,
  }) : _locale = locale,
       _themeMode = themeMode,
       _onChanged = onChanged;

  AppLocale _locale;
  ThemeMode _themeMode;
  final SettingsWriter? _onChanged;

  AppLocale get locale => _locale;
  ThemeMode get themeMode => _themeMode;

  bool get isDark => _themeMode != ThemeMode.light;

  void toggleLocale() => setLocale(_locale.other);

  void setLocale(AppLocale value) {
    if (_locale == value) return;
    _locale = value;
    _save();
  }

  void toggleTheme() => setThemeMode(isDark ? ThemeMode.light : ThemeMode.dark);

  void setThemeMode(ThemeMode value) {
    if (_themeMode == value) return;
    _themeMode = value;
    _save();
  }

  void _save() {
    _onChanged?.call(_locale, _themeMode);
    notifyListeners();
  }
}

class SettingsScope extends InheritedNotifier<AppSettings> {
  const SettingsScope({
    required AppSettings super.notifier,
    required super.child,
    super.key,
  });

  static AppSettings of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<SettingsScope>();
    assert(scope != null, 'SettingsScope не найден выше по дереву');
    return scope!.notifier!;
  }
}
