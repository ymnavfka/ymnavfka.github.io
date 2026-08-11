import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'core/settings.dart';
import 'core/theme.dart';
import 'data/resume.dart';
import 'pages/home_page.dart';

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({required this.settings, super.key});

  final AppSettings settings;

  @override
  Widget build(BuildContext context) {
    return SettingsScope(
      notifier: settings,
      child: Builder(
        builder: (context) {
          final settings = SettingsScope.of(context);
          final locale = settings.locale;

          return MaterialApp(
            title: '${resume.name(locale)} — ${resume.role(locale)}',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: settings.themeMode,
            scrollBehavior: const _WebScrollBehavior(),
            home: const HomePage(),
          );
        },
      ),
    );
  }
}

/// В вебе страницу листают и мышью, и трекпадом, и пальцем.
class _WebScrollBehavior extends MaterialScrollBehavior {
  const _WebScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => const {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
    PointerDeviceKind.trackpad,
    PointerDeviceKind.stylus,
  };
}
