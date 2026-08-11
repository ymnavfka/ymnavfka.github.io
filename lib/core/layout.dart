import 'package:flutter/widgets.dart';

/// Ширины экрана, на которых меняется вёрстка.
enum ScreenSize { mobile, tablet, desktop }

abstract final class Layout {
  static const maxContentWidth = 1120.0;
  static const navHeight = 68.0;

  static ScreenSize sizeOf(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width < 720) return ScreenSize.mobile;
    if (width < 1080) return ScreenSize.tablet;
    return ScreenSize.desktop;
  }

  static double horizontalPadding(BuildContext context) =>
      switch (sizeOf(context)) {
        ScreenSize.mobile => 20,
        ScreenSize.tablet => 40,
        ScreenSize.desktop => 56,
      };

  static double sectionSpacing(BuildContext context) =>
      switch (sizeOf(context)) {
        ScreenSize.mobile => 72,
        ScreenSize.tablet => 96,
        ScreenSize.desktop => 128,
      };
}

extension LayoutContext on BuildContext {
  ScreenSize get screen => Layout.sizeOf(this);
  bool get isMobile => screen == ScreenSize.mobile;
  bool get isDesktop => screen == ScreenSize.desktop;

  /// Значение, зависящее от ширины экрана: `context.adaptive(mobile: 1, desktop: 3)`.
  T adaptive<T>({required T mobile, T? tablet, required T desktop}) =>
      switch (screen) {
        ScreenSize.mobile => mobile,
        ScreenSize.tablet => tablet ?? desktop,
        ScreenSize.desktop => desktop,
      };
}
