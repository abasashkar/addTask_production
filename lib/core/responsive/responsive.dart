import 'package:flutter/widgets.dart';

/// Simple responsive breakpoints + helpers used across the dashboard.
enum DeviceType { mobile, tablet, desktop }

class Responsive {
  Responsive._();

  static const double mobileMax = 720;
  static const double tabletMax = 1100;

  static DeviceType of(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width < mobileMax) return DeviceType.mobile;
    if (width < tabletMax) return DeviceType.tablet;
    return DeviceType.desktop;
  }

  static bool isMobile(BuildContext context) =>
      of(context) == DeviceType.mobile;

  static bool isTablet(BuildContext context) =>
      of(context) == DeviceType.tablet;

  static bool isDesktop(BuildContext context) =>
      of(context) == DeviceType.desktop;

  /// Whether the persistent left sidebar should be shown inline.
  static bool showSidebar(BuildContext context) => !isMobile(context);

  /// Whether the right info panel (calendar / events) is shown inline.
  static bool showRightPanel(BuildContext context) => isDesktop(context);
}

/// Builds different widgets per device type.
class ResponsiveBuilder extends StatelessWidget {
  const ResponsiveBuilder({
    super.key,
    required this.mobile,
    this.tablet,
    required this.desktop,
  });

  final Widget mobile;
  final Widget? tablet;
  final Widget desktop;

  @override
  Widget build(BuildContext context) {
    switch (Responsive.of(context)) {
      case DeviceType.mobile:
        return mobile;
      case DeviceType.tablet:
        return tablet ?? desktop;
      case DeviceType.desktop:
        return desktop;
    }
  }
}
