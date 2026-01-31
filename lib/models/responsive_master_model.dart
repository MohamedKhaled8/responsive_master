import 'package:flutter/material.dart';
import '../enums/screen_type_enums.dart';
import '../enums/device_type_enums.dart';

class ResponsiveMasterModel {
  final double screenHeight;
  final double screenWidth;
  final double screenHeightSafe;
  final double screenWidthSafe;
  final Orientation orientation;
  final double parentHeight;
  final double parentWidth;
  final DeviceScreenType screenType;
  final DeviceType deviceType;
  final double safeAreaTop;
  final double safeAreaBottom;
  final double safeAreaLeft;
  final double safeAreaRight;
  final double pixelRatio;
  final double aspectRatio;
  final double textScaleFactor;
  final bool isRTL;

  ResponsiveMasterModel({
    required this.screenHeight,
    required this.screenWidth,
    required this.screenHeightSafe,
    required this.screenWidthSafe,
    required this.orientation,
    required this.parentHeight,
    required this.parentWidth,
    required this.screenType,
    required this.deviceType,
    required this.safeAreaTop,
    required this.safeAreaBottom,
    required this.safeAreaLeft,
    required this.safeAreaRight,
    required this.pixelRatio,
    required this.aspectRatio,
    required this.textScaleFactor,
    required this.isRTL,
  });
}
