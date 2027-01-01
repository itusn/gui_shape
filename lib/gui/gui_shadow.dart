import 'package:material_ui/material_ui.dart';

/// Specification of a shadow consisting of [color] and [elevation].
class GuiShadow {
  /// Color of shadow
  final Color color;

  /// Elevation of shadow
  final double elevation;

  /// Define a shadow with [color] and [elevation].
  const GuiShadow({
    required this.color,
    required this.elevation,
  });
}
