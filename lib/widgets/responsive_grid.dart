import 'package:flutter/material.dart';
import '../models/device_data.dart';
import '../enums/screen_type_enums.dart';

/// Responsive Grid System
/// Automatically adjusts column count based on screen size
class ResponsiveGrid extends StatelessWidget {
  /// Number of columns on mobile devices
  final int mobileColumns;

  /// Number of columns on tablet devices
  final int tabletColumns;

  /// Number of columns on desktop devices
  final int desktopColumns;

  /// Spacing between grid items (horizontal and vertical)
  final double spacing;

  /// Aspect ratio of grid items (width / height)
  final double childAspectRatio;

  /// List of widgets to display in the grid
  final List<Widget> children;

  /// Main axis spacing (vertical spacing)
  final double? mainAxisSpacing;

  /// Cross axis spacing (horizontal spacing)
  final double? crossAxisSpacing;

  /// Padding around the grid
  final EdgeInsetsGeometry? padding;

  /// Whether the grid should shrink wrap
  final bool shrinkWrap;

  /// Scroll physics
  final ScrollPhysics? physics;

  const ResponsiveGrid({
    super.key,
    this.mobileColumns = 2,
    this.tabletColumns = 3,
    this.desktopColumns = 4,
    this.spacing = 16.0,
    this.childAspectRatio = 1.0,
    required this.children,
    this.mainAxisSpacing,
    this.crossAxisSpacing,
    this.padding,
    this.shrinkWrap = false,
    this.physics,
  });

  int get _columnCount {
    switch (DeviceData.screenType) {
      case DeviceScreenType.desktop:
        return desktopColumns;
      case DeviceScreenType.tablet:
        return tabletColumns;
      case DeviceScreenType.mobile:
        return mobileColumns;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: _columnCount,
      mainAxisSpacing: mainAxisSpacing ?? spacing,
      crossAxisSpacing: crossAxisSpacing ?? spacing,
      childAspectRatio: childAspectRatio,
      padding: padding,
      shrinkWrap: shrinkWrap,
      physics: physics,
      children: children,
    );
  }
}

/// Responsive Grid Builder
/// For building grids with dynamic content
class ResponsiveGridBuilder extends StatelessWidget {
  /// Number of columns on mobile devices
  final int mobileColumns;

  /// Number of columns on tablet devices
  final int tabletColumns;

  /// Number of columns on desktop devices
  final int desktopColumns;

  /// Spacing between grid items
  final double spacing;

  /// Aspect ratio of grid items
  final double childAspectRatio;

  /// Number of items in the grid
  final int itemCount;

  /// Builder function for grid items
  final Widget Function(BuildContext context, int index) itemBuilder;

  /// Main axis spacing
  final double? mainAxisSpacing;

  /// Cross axis spacing
  final double? crossAxisSpacing;

  /// Padding around the grid
  final EdgeInsetsGeometry? padding;

  /// Whether the grid should shrink wrap
  final bool shrinkWrap;

  /// Scroll physics
  final ScrollPhysics? physics;

  const ResponsiveGridBuilder({
    super.key,
    this.mobileColumns = 2,
    this.tabletColumns = 3,
    this.desktopColumns = 4,
    this.spacing = 16.0,
    this.childAspectRatio = 1.0,
    required this.itemCount,
    required this.itemBuilder,
    this.mainAxisSpacing,
    this.crossAxisSpacing,
    this.padding,
    this.shrinkWrap = false,
    this.physics,
  });

  int get _columnCount {
    switch (DeviceData.screenType) {
      case DeviceScreenType.desktop:
        return desktopColumns;
      case DeviceScreenType.tablet:
        return tabletColumns;
      case DeviceScreenType.mobile:
        return mobileColumns;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: _columnCount,
        mainAxisSpacing: mainAxisSpacing ?? spacing,
        crossAxisSpacing: crossAxisSpacing ?? spacing,
        childAspectRatio: childAspectRatio,
      ),
      itemCount: itemCount,
      itemBuilder: itemBuilder,
      padding: padding,
      shrinkWrap: shrinkWrap,
      physics: physics,
    );
  }
}

/// Responsive Wrap
/// Automatically adjusts spacing based on screen size
class ResponsiveWrap extends StatelessWidget {
  /// Children widgets
  final List<Widget> children;

  /// Spacing on mobile
  final double mobileSpacing;

  /// Spacing on tablet
  final double tabletSpacing;

  /// Spacing on desktop
  final double desktopSpacing;

  /// Run spacing on mobile
  final double mobileRunSpacing;

  /// Run spacing on tablet
  final double tabletRunSpacing;

  /// Run spacing on desktop
  final double desktopRunSpacing;

  /// Alignment
  final WrapAlignment alignment;

  /// Cross axis alignment
  final WrapCrossAlignment crossAxisAlignment;

  /// Direction
  final Axis direction;

  const ResponsiveWrap({
    super.key,
    required this.children,
    this.mobileSpacing = 8.0,
    this.tabletSpacing = 12.0,
    this.desktopSpacing = 16.0,
    this.mobileRunSpacing = 8.0,
    this.tabletRunSpacing = 12.0,
    this.desktopRunSpacing = 16.0,
    this.alignment = WrapAlignment.start,
    this.crossAxisAlignment = WrapCrossAlignment.start,
    this.direction = Axis.horizontal,
  });

  double get _spacing {
    switch (DeviceData.screenType) {
      case DeviceScreenType.desktop:
        return desktopSpacing;
      case DeviceScreenType.tablet:
        return tabletSpacing;
      case DeviceScreenType.mobile:
        return mobileSpacing;
    }
  }

  double get _runSpacing {
    switch (DeviceData.screenType) {
      case DeviceScreenType.desktop:
        return desktopRunSpacing;
      case DeviceScreenType.tablet:
        return tabletRunSpacing;
      case DeviceScreenType.mobile:
        return mobileRunSpacing;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: _spacing,
      runSpacing: _runSpacing,
      alignment: alignment,
      crossAxisAlignment: crossAxisAlignment,
      direction: direction,
      children: children,
    );
  }
}
