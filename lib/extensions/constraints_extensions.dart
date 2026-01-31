import 'dart:math';
import 'package:flutter/material.dart';
import '../extensions/responsive_nums.dart';

/// Extension on BoxConstraints for responsive operations
extension ResponsiveConstraints on BoxConstraints {
  /// Get percentage of max width
  double percentWidth(num percent) {
    return maxWidth * (percent / 100);
  }

  /// Get percentage of max height
  double percentHeight(num percent) {
    return maxHeight * (percent / 100);
  }

  /// Get percentage of min width
  double percentMinWidth(num percent) {
    return minWidth * (percent / 100);
  }

  /// Get percentage of min height
  double percentMinHeight(num percent) {
    return minHeight * (percent / 100);
  }

  /// Check if constraints are tight
  bool get isTight => hasTightWidth && hasTightHeight;

  /// Check if constraints are loose
  bool get isLoose => !isTight;

  /// Get the diagonal of the constraints
  double get diagonal {
    return sqrt(maxWidth * maxWidth + maxHeight * maxHeight);
  }

  /// Get aspect ratio of constraints
  double get aspectRatio {
    if (maxHeight == 0) return 0;
    return maxWidth / maxHeight;
  }
}

/// Extension on num for constraint-based responsive values
extension ConstraintResponsive on num {
  /// Get percentage of constraints width
  double percentOf(BoxConstraints constraints, {bool width = true}) {
    return this * (width ? constraints.maxWidth : constraints.maxHeight) / 100;
  }

  /// Get value scaled to constraints
  double scaleTo(
    BoxConstraints constraints, {
    required double designWidth,
    bool useWidth = true,
  }) {
    final reference = useWidth ? constraints.maxWidth : constraints.maxHeight;
    return this * reference / designWidth;
  }
}

/// Helper class for working with constraints
class ConstraintsHelper {
  /// Create constraints with responsive values
  static BoxConstraints responsive({
    double? minWidth,
    double? maxWidth,
    double? minHeight,
    double? maxHeight,
  }) {
    return BoxConstraints(
      minWidth: minWidth?.w ?? 0,
      maxWidth: maxWidth?.w ?? double.infinity,
      minHeight: minHeight?.h ?? 0,
      maxHeight: maxHeight?.h ?? double.infinity,
    );
  }

  /// Create tight constraints with responsive values
  static BoxConstraints tight({
    required double width,
    required double height,
  }) {
    return BoxConstraints.tightFor(
      width: width.w,
      height: height.h,
    );
  }

  /// Create loose constraints with responsive values
  static BoxConstraints loose({
    required double width,
    required double height,
  }) {
    return BoxConstraints.loose(
      Size(width.w, height.h),
    );
  }

  /// Create expand constraints
  static BoxConstraints expand({
    double? width,
    double? height,
  }) {
    return BoxConstraints.expand(
      width: width?.w,
      height: height?.h,
    );
  }
}
