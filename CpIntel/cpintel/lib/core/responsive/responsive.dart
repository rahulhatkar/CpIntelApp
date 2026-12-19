import 'package:flutter/widgets.dart';

import 'app_breakpoints.dart';

enum ScreenSize { small, mobile, tablet, desktop }

class Responsive {
  const Responsive(this.context);

  final BuildContext context;

  Size get size => MediaQuery.sizeOf(context);
  double get width => size.width;
  double get height => size.height;
  bool get isLandscape => size.width > size.height;

  ScreenSize get screenSize {
    if (width < AppBreakpoints.smallPhone) return ScreenSize.small;
    if (width < AppBreakpoints.mobile) return ScreenSize.mobile;
    if (width < AppBreakpoints.tablet) return ScreenSize.tablet;
    return ScreenSize.desktop;
  }

  double spacing([double multiplier = 1]) {
    switch (screenSize) {
      case ScreenSize.small:
        return 12 * multiplier;
      case ScreenSize.mobile:
        return 16 * multiplier;
      case ScreenSize.tablet:
      case ScreenSize.desktop:
        return 24 * multiplier;
    }
  }
}
