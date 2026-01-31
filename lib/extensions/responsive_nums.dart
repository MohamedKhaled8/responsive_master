import 'dart:math';

import '../models/device_data.dart';
import '../config/responsive_master_config.dart';
import '../utils/responsive_cache.dart';

extension ResponsiveNums on num {
  // ==================== CSS Units ====================

  /// Centimeters to pixels
  double get cm => this * 37.8;

  /// Millimeters to pixels
  double get mm => this * 3.78;

  /// Quarter-millimeters to pixels
  double get Q => this * 0.945;

  /// Inches to pixels
  double get inches => this * 96;

  /// Picas to pixels (1/6th of 1 inch)
  double get pc => this * 16;

  /// Points to pixels (1/72th of 1 inch)
  double get pt => this * inches / 72;

  /// Pixels (identity conversion)
  double get px => toDouble();

  // ==================== Viewport Units ====================

  /// Viewport minimum (smallest of width/height)
  double get vmin => this * min(DeviceData.height, DeviceData.width) / 100;

  /// Viewport maximum (largest of width/height)
  double get vmax => this * max(DeviceData.height, DeviceData.width) / 100;

  // ==================== Standard Responsive Units ====================

  /// Height percentage (0-100)
  /// Example: 50.h = 50% of screen height
  double get h {
    final config = ResponsiveMasterConfig.instance;
    if (!config.enableCaching) {
      return this * DeviceData.height / 100;
    }

    return ResponsiveCache.getOrCompute(
      'h_$this',
      () => this * DeviceData.height / 100,
      width: DeviceData.width,
      height: DeviceData.height,
      orientation: DeviceData.orientation.toString(),
    );
  }

  /// Width percentage (0-100)
  /// Example: 50.w = 50% of screen width
  double get w {
    final config = ResponsiveMasterConfig.instance;
    if (!config.enableCaching) {
      return this * DeviceData.width / 100;
    }

    return ResponsiveCache.getOrCompute(
      'w_$this',
      () => this * DeviceData.width / 100,
      width: DeviceData.width,
      height: DeviceData.height,
      orientation: DeviceData.orientation.toString(),
    );
  }

  // ==================== Safe Area Units ====================

  /// Height percentage excluding safe area (notches, status bar, etc.)
  /// Example: 50.hSafe = 50% of usable screen height
  double get hSafe {
    final config = ResponsiveMasterConfig.instance;
    if (!config.enableCaching) {
      return this * DeviceData.heightSafe / 100;
    }

    return ResponsiveCache.getOrCompute(
      'hSafe_$this',
      () => this * DeviceData.heightSafe / 100,
      width: DeviceData.width,
      height: DeviceData.height,
      orientation: DeviceData.orientation.toString(),
    );
  }

  /// Width percentage excluding safe area
  /// Example: 50.wSafe = 50% of usable screen width
  double get wSafe {
    final config = ResponsiveMasterConfig.instance;
    if (!config.enableCaching) {
      return this * DeviceData.widthSafe / 100;
    }

    return ResponsiveCache.getOrCompute(
      'wSafe_$this',
      () => this * DeviceData.widthSafe / 100,
      width: DeviceData.width,
      height: DeviceData.height,
      orientation: DeviceData.orientation.toString(),
    );
  }

  // ==================== Scalable Pixel (SP) Units ====================

  /// Scalable pixel - adapts to screen size and pixel density
  /// Improved formula for better consistency across devices
  double get sp {
    final config = ResponsiveMasterConfig.instance;

    if (!config.enableCaching) {
      return _calculateSp();
    }

    return ResponsiveCache.getOrCompute(
      'sp_$this',
      () => _calculateSp(),
      width: DeviceData.width,
      height: DeviceData.height,
      orientation: DeviceData.orientation.toString(),
    );
  }

  double _calculateSp() {
    // Improved SP calculation based on screen diagonal
    final diagonal = sqrt(pow(DeviceData.width, 2) + pow(DeviceData.height, 2));
    final baseSize = diagonal / 100;
    return this * baseSize / 10;
  }

  /// Scalable pixel with text scale factor (for accessibility)
  /// Respects system font size settings
  double get spScaled {
    return sp * DeviceData.textScaleFactor;
  }

  /// Scalable pixel alternative using aspect ratio
  /// Legacy formula for backward compatibility
  double get spa {
    final config = ResponsiveMasterConfig.instance;

    if (!config.enableCaching) {
      return this * (((h + w) + (240 * DeviceData.aspectRatio)) / 2) / 100;
    }

    return ResponsiveCache.getOrCompute(
      'spa_$this',
      () => this * (((h + w) + (240 * DeviceData.aspectRatio)) / 2) / 100,
      width: DeviceData.width,
      height: DeviceData.height,
      orientation: DeviceData.orientation.toString(),
    );
  }

  // ==================== Density-Independent Pixels ====================

  /// Density-independent pixel
  double get dp {
    final config = ResponsiveMasterConfig.instance;

    if (!config.enableCaching) {
      return this * (w * 160) / DeviceData.pixelRatio;
    }

    return ResponsiveCache.getOrCompute(
      'dp_$this',
      () => this * (w * 160) / DeviceData.pixelRatio,
      width: DeviceData.width,
      height: DeviceData.height,
      orientation: DeviceData.orientation.toString(),
    );
  }

  // ==================== Design-Based Scaling ====================

  /// Scale based on design width (like flutter_screenutil)
  /// Requires setting designWidth in ResponsiveMasterConfig
  double get sw {
    final config = ResponsiveMasterConfig.instance;
    final designWidth = config.designWidth;

    if (designWidth == null) {
      return w; // Fallback to percentage-based
    }

    if (!config.enableCaching) {
      return this * DeviceData.width / designWidth;
    }

    return ResponsiveCache.getOrCompute(
      'sw_$this',
      () => this * DeviceData.width / designWidth,
      width: DeviceData.width,
      height: DeviceData.height,
      orientation: DeviceData.orientation.toString(),
    );
  }

  /// Scale based on design height (like flutter_screenutil)
  /// Requires setting designHeight in ResponsiveMasterConfig
  double get sh {
    final config = ResponsiveMasterConfig.instance;
    final designHeight = config.designHeight;

    if (designHeight == null) {
      return h; // Fallback to percentage-based
    }

    if (!config.enableCaching) {
      return this * DeviceData.height / designHeight;
    }

    return ResponsiveCache.getOrCompute(
      'sh_$this',
      () => this * DeviceData.height / designHeight,
      width: DeviceData.width,
      height: DeviceData.height,
      orientation: DeviceData.orientation.toString(),
    );
  }

  // ==================== Aspect Ratio Helpers ====================

  /// Calculate width for 16:9 aspect ratio
  double get ar16_9 => this * 9 / 16;

  /// Calculate width for 4:3 aspect ratio
  double get ar4_3 => this * 3 / 4;

  /// Calculate width for 1:1 aspect ratio (square)
  double get ar1_1 => this * 1;

  /// Calculate width for 21:9 aspect ratio (ultrawide)
  double get ar21_9 => this * 9 / 21;

  // ==================== Utility Conversions ====================

  /// Convert to Duration in milliseconds
  Duration get ms => Duration(milliseconds: toInt());

  /// Convert to Duration in seconds
  Duration get seconds => Duration(seconds: toInt());

  /// Convert to Duration in minutes
  Duration get minutes => Duration(minutes: toInt());
}
