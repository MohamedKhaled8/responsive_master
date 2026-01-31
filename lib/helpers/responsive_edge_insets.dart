import 'package:flutter/material.dart';
import '../extensions/responsive_nums.dart';

/// Responsive EdgeInsets helper
/// Makes it easy to create responsive padding and margins
class ResponsiveEdgeInsets {
  /// Create symmetric responsive padding
  ///
  /// Example:
  /// ```dart
  /// padding: ResponsiveEdgeInsets.symmetric(horizontal: 5, vertical: 2)
  /// // horizontal: 5% of width, vertical: 2% of height
  /// ```
  static EdgeInsets symmetric({
    double? horizontal,
    double? vertical,
  }) {
    return EdgeInsets.symmetric(
      horizontal: horizontal?.w ?? 0,
      vertical: vertical?.h ?? 0,
    );
  }

  /// Create symmetric responsive padding using safe area
  static EdgeInsets symmetricSafe({
    double? horizontal,
    double? vertical,
  }) {
    return EdgeInsets.symmetric(
      horizontal: horizontal?.wSafe ?? 0,
      vertical: vertical?.hSafe ?? 0,
    );
  }

  /// Create responsive padding for all sides
  ///
  /// Example:
  /// ```dart
  /// padding: ResponsiveEdgeInsets.all(5)
  /// // 5% of screen width on all sides
  /// ```
  static EdgeInsets all(double value) {
    return EdgeInsets.all(value.w);
  }

  /// Create responsive padding for all sides using safe area
  static EdgeInsets allSafe(double value) {
    return EdgeInsets.all(value.wSafe);
  }

  /// Create responsive padding with individual values
  ///
  /// Example:
  /// ```dart
  /// padding: ResponsiveEdgeInsets.only(
  ///   left: 2,
  ///   top: 3,
  ///   right: 2,
  ///   bottom: 1,
  /// )
  /// ```
  static EdgeInsets only({
    double? left,
    double? top,
    double? right,
    double? bottom,
  }) {
    return EdgeInsets.only(
      left: left?.w ?? 0,
      top: top?.h ?? 0,
      right: right?.w ?? 0,
      bottom: bottom?.h ?? 0,
    );
  }

  /// Create responsive padding with individual values using safe area
  static EdgeInsets onlySafe({
    double? left,
    double? top,
    double? right,
    double? bottom,
  }) {
    return EdgeInsets.only(
      left: left?.wSafe ?? 0,
      top: top?.hSafe ?? 0,
      right: right?.wSafe ?? 0,
      bottom: bottom?.hSafe ?? 0,
    );
  }

  /// Create responsive padding from LTRB values
  static EdgeInsets fromLTRB(
    double left,
    double top,
    double right,
    double bottom,
  ) {
    return EdgeInsets.fromLTRB(
      left.w,
      top.h,
      right.w,
      bottom.h,
    );
  }

  /// Create responsive padding from LTRB values using safe area
  static EdgeInsets fromLTRBSafe(
    double left,
    double top,
    double right,
    double bottom,
  ) {
    return EdgeInsets.fromLTRB(
      left.wSafe,
      top.hSafe,
      right.wSafe,
      bottom.hSafe,
    );
  }
}

/// Extension on EdgeInsets for responsive operations
extension ResponsiveEdgeInsetsExtension on EdgeInsets {
  /// Scale EdgeInsets responsively
  EdgeInsets get responsive {
    return EdgeInsets.fromLTRB(
      left.w,
      top.h,
      right.w,
      bottom.h,
    );
  }

  /// Scale EdgeInsets responsively using safe area
  EdgeInsets get responsiveSafe {
    return EdgeInsets.fromLTRB(
      left.wSafe,
      top.hSafe,
      right.wSafe,
      bottom.hSafe,
    );
  }
}
