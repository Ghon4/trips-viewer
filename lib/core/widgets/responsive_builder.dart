import 'package:flutter/material.dart';
import '../constants/app_dimensions.dart';

class ResponsiveBuilder extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget? desktop;
  
  const ResponsiveBuilder({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
  });
  
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= AppDimensions.tabletBreakpoint) {
          return desktop ?? tablet ?? mobile;
        } else if (constraints.maxWidth >= AppDimensions.mobileBreakpoint) {
          return tablet ?? mobile;
        } else {
          return mobile;
        }
      },
    );
  }
  
  static int getGridColumns(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width >= AppDimensions.tabletBreakpoint) {
      return 5; // Desktop: 5 columns
    } else if (width >= AppDimensions.mobileBreakpoint) {
      return 3; // Tablet: 3 columns
    } else {
      return 1; // Mobile: 1 column
    }
  }
  
  static double getCardWidth(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final columns = getGridColumns(context);
    final availableWidth = width - (AppDimensions.pageHorizontalMargin * 2);
    final gapWidth = (columns - 1) * AppDimensions.gridGap;
    return (availableWidth - gapWidth) / columns;
  }
}
