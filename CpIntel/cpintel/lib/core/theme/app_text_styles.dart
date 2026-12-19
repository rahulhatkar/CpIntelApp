import 'package:material_ui/material_ui.dart';

abstract final class AppTextStyles {
  static const heading = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    height: 1.2,
  );

  static const subtitle = TextStyle(fontSize: 18, fontWeight: FontWeight.w600);

  static const body = TextStyle(fontSize: 16, fontWeight: FontWeight.w400);

  static const caption = TextStyle(fontSize: 12, fontWeight: FontWeight.w400);

  static const button = TextStyle(fontSize: 14, fontWeight: FontWeight.w600);

  static const label = TextStyle(fontSize: 14, fontWeight: FontWeight.w500);
}
