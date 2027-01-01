import 'package:material_ui/material_ui.dart';
import '../shape/i_gui_shape.dart';
import 'gui_shadow.dart';

/// A stateless widget for clipping a shape (implementing [IGuiShape] interface) around a [child] widget.
/// An array of shadows may be defined to create impression of elevation (aka floating effect).
class GuiClipShape extends StatelessWidget {
  /// Child widget
  final Widget? child;

  /// Shape of clip region
  final IGuiShape shape;

  /// List of shadows
  final List<GuiShadow>? shadows;

  /// Create a clip with a specified shape (ie. [GuiCustomShape], [GuiShapePolygon], [GuiShapeStar], ...)
  /// Shadows with color and elevation may be defined to create floating effect.
  /// The child widget is clipped to the specified shape
  const GuiClipShape(
      {Key? key, required this.shape, this.shadows = const [], this.child})
      : super(key: key);

  /// Render a clipped child widget
  @override
  Widget build(BuildContext context) {
    return AspectRatio(
        aspectRatio: 1.0,
        child: CustomPaint(
            painter: GuiShapeShadowPainter(shape, shadows!),
            child: ClipPath(
              clipper: GuiShapeClipper(shape),
              child: child,
            )));
  }
}

/// Provides a polygon shaped clip path.
class GuiShapeClipper extends CustomClipper<Path> {
  /// Shape of clipper
  final IGuiShape shape;

  /// Create a polygon clipper with the provided specs.
  GuiShapeClipper(this.shape);

  /// Return path for clipper within [size] dimensions
  @override
  Path getClip(Size size) {
    return shape.getPath(size: size);
  }

  /// Should reclip always returns true
  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return true;
  }
}

/// A polygon shaped shadow
class GuiShapeShadowPainter extends CustomPainter {
  /// Shape of shadow painter
  final IGuiShape shape;

  /// List of shadows
  final List<GuiShadow>? boxShadows;

  /// Creates a polygon shaped shadow
  GuiShapeShadowPainter(this.shape, this.boxShadows);

  /// Paint shadows
  @override
  void paint(Canvas canvas, Size size) {
    if (boxShadows != null) {
      Path path = shape.getPath(size: size);
      for (GuiShadow shadow in boxShadows!) {
        canvas.drawShadow(path, shadow.color, shadow.elevation, false);
      }
    }
  }

  /// Should repaint always returns true
  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}
