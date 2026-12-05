import 'package:material_ui/material_ui.dart';

abstract final class AppTextStyles {
  /// Angka uang memakai tabular figures agar kolom nominal rata.
  static const TextStyle money = TextStyle(
    fontFeatures: [FontFeature.tabularFigures()],
    fontWeight: FontWeight.w600,
  );

  static const TextStyle numeric = TextStyle(
    fontFeatures: [FontFeature.tabularFigures()],
  );
}
