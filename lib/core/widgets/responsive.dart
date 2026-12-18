import 'package:material_ui/material_ui.dart';

/// Width breakpoints (Material 3 window size classes).
abstract final class Breakpoints {
  /// From here on (iPad / tablets) the layout switches to the wide variant.
  static const double medium = 600;

  /// Max width of a screen's main content on large screens.
  static const double contentMaxWidth = 720;
}

extension ResponsiveContext on BuildContext {
  /// True on tablet-sized windows (iPad portrait & landscape).
  bool get isWide => MediaQuery.sizeOf(this).width >= Breakpoints.medium;
}

/// Centers a screen body and caps its width so content doesn't stretch
/// across the whole iPad screen. A no-op on phones.
class ResponsiveBody extends StatelessWidget {
  const ResponsiveBody({
    super.key,
    required this.child,
    this.maxWidth = Breakpoints.contentMaxWidth,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth <= maxWidth) return child;
        // Same constraints a Scaffold body gets (tight width, loose height),
        // just narrower.
        return Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints.tightFor(
              width: maxWidth,
            ).copyWith(minHeight: 0, maxHeight: constraints.maxHeight),
            child: child,
          ),
        );
      },
    );
  }
}
