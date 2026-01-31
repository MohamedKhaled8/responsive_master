// ignore_for_file: deprecated_member_use
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../enums/device_type_enums.dart';
import '../enums/screen_type_enums.dart';
import '../config/responsive_master_config.dart';

class DeviceData {
  /// Device's BoxConstraints
  static late BoxConstraints boxConstraints;

  /// Device's Orientation
  static late Orientation orientation;

  /// Type of Screen
  static late DeviceScreenType screenType;

  /// Type of Device
  static late DeviceType deviceType;

  /// Device's Height (full screen height)
  static late double height;

  /// Device's Width (full screen width)
  static late double width;

  /// Device's Height excluding safe area
  static late double heightSafe;

  /// Device's Width excluding safe area
  static late double widthSafe;

  /// Safe Area Top Padding
  static late double safeAreaTop;

  /// Safe Area Bottom Padding
  static late double safeAreaBottom;

  /// Safe Area Left Padding
  static late double safeAreaLeft;

  /// Safe Area Right Padding
  static late double safeAreaRight;

  /// Device's Aspect Ratio
  static late double aspectRatio;

  /// Device's Pixel Ratio
  static late double pixelRatio;

  /// System Text Scale Factor
  static late double textScaleFactor;

  /// Whether the device is in RTL mode
  static late bool isRTL;

  /// Status bar height
  static late double statusBarHeight;

  /// Bottom navigation bar height
  static late double navigationBarHeight;

  static void setDeviceData(
    BuildContext context,
    BoxConstraints constraints,
    Orientation currentOrientation,
  ) {
    final mediaQuery = MediaQuery.of(context);
    final padding = mediaQuery.padding;
    final viewPadding = mediaQuery.viewPadding;

    // Sets boxconstraints and orientation
    boxConstraints = constraints;
    orientation = currentOrientation;

    // Sets screen width and height
    width = boxConstraints.maxWidth;
    height = boxConstraints.maxHeight;

    // Set safe area insets
    safeAreaTop = padding.top;
    safeAreaBottom = padding.bottom;
    safeAreaLeft = padding.left;
    safeAreaRight = padding.right;

    // Set status bar and navigation bar heights
    statusBarHeight = viewPadding.top;
    navigationBarHeight = viewPadding.bottom;

    // Calculate safe dimensions
    heightSafe = height - safeAreaTop - safeAreaBottom;
    widthSafe = width - safeAreaLeft - safeAreaRight;

    // Set screen type and device type
    deviceType = getDeviceType(defaultTargetPlatform);
    screenType = getScreenType(mediaQuery);

    // Sets aspect and pixel ratio
    aspectRatio = constraints.constrainDimensions(width, height).aspectRatio;
    pixelRatio = View.of(context).devicePixelRatio;

    // Set text scale factor
    final config = ResponsiveMasterConfig.instance;
    double rawTextScale = mediaQuery.textScaleFactor;

    if (config.respectTextScaleFactor) {
      textScaleFactor = rawTextScale.clamp(
        config.minTextScaleFactor,
        config.maxTextScaleFactor,
      );
    } else {
      textScaleFactor = 1.0;
    }

    // Set RTL mode
    isRTL = Directionality.of(context) == TextDirection.rtl;

    // Debug logging
    if (config.debugMode) {
      debugPrint('📱 ResponsiveMaster Device Data Updated:');
      debugPrint(
          '   Screen: ${width.toStringAsFixed(1)} x ${height.toStringAsFixed(1)}');
      debugPrint(
          '   Safe: ${widthSafe.toStringAsFixed(1)} x ${heightSafe.toStringAsFixed(1)}');
      debugPrint('   Type: $screenType');
      debugPrint('   Orientation: $orientation');
      debugPrint('   Text Scale: ${textScaleFactor.toStringAsFixed(2)}');
      debugPrint('   RTL: $isRTL');
    }
  }

  static DeviceScreenType getScreenType(MediaQueryData mediaQuery) {
    final config = ResponsiveMasterConfig.instance;
    final Orientation orientation = mediaQuery.orientation;
    double width = mediaQuery.size.width;

    // For mobile devices in landscape, use height as width for breakpoint calculation
    if ((deviceType == DeviceType.mobile || deviceType == DeviceType.ios) &&
        orientation == Orientation.landscape) {
      width = mediaQuery.size.height;
    }

    // Use configurable breakpoints
    if (width >= config.desktopBreakpoint) {
      return DeviceScreenType.desktop;
    } else if (width >= config.tabletBreakpoint) {
      return DeviceScreenType.tablet;
    } else {
      return DeviceScreenType.mobile;
    }
  }

  static DeviceType getDeviceType(TargetPlatform deviceType) {
    if (kIsWeb) {
      return DeviceType.web;
    } else if (deviceType == TargetPlatform.android) {
      return DeviceType.mobile;
    } else if (deviceType == TargetPlatform.iOS) {
      return DeviceType.ios;
    } else if (deviceType == TargetPlatform.windows) {
      return DeviceType.windows;
    } else if (deviceType == TargetPlatform.linux) {
      return DeviceType.linux;
    } else if (deviceType == TargetPlatform.macOS) {
      return DeviceType.macOs;
    } else {
      return DeviceType.fuchsia;
    }
  }
}
