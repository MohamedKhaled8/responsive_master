// ignore_for_file: deprecated_member_use
library responsive_master;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'models/device_data.dart';
import 'models/responsive_master_model.dart';
import 'config/responsive_master_config.dart';

class ResponsiveMaster extends StatelessWidget {
  final Widget Function(
    BuildContext context,
    ResponsiveMasterModel deviceInfo,
  ) builder;
  final bool materialApp;
  final ResponsiveMasterConfig? config; // ✨ New config parameter

  const ResponsiveMaster({
    super.key,
    required this.builder,
    this.materialApp = false,
    this.config,
  });

  @override
  Widget build(BuildContext context) {
    // ✨ Initialize config if provided
    if (config != null) {
      ResponsiveMasterConfig.configure(config!);
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final MediaQueryData mediaQueryData = MediaQuery.of(context);

        if (materialApp) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            DeviceData.setDeviceData(
              context,
              constraints,
              mediaQueryData.orientation,
            );
          });
        }

        // Ensure Config is initialized if not already (using defaults)
        // Just purely for safety, though configure() should be called in main
        final config = ResponsiveMasterConfig.instance;

        // Determine correct text scale factor based on config
        double textScaleFactor = mediaQueryData.textScaleFactor;
        if (config.respectTextScaleFactor) {
          double clampedScale = textScaleFactor.clamp(
              config.minTextScaleFactor, config.maxTextScaleFactor);

          if (!config.allowFontScalingBeyondLimit) {
            textScaleFactor = clampedScale;
          }
        } else {
          textScaleFactor = 1.0;
        }

        final deviceInfo = ResponsiveMasterModel(
          screenHeight: mediaQueryData.size.height,
          screenWidth: mediaQueryData.size.width,
          screenHeightSafe: mediaQueryData.size.height -
              mediaQueryData.padding.top -
              mediaQueryData.padding.bottom,
          screenWidthSafe: mediaQueryData.size.width -
              mediaQueryData.padding.left -
              mediaQueryData.padding.right,
          orientation: mediaQueryData.orientation,
          parentHeight: constraints.maxHeight,
          parentWidth: constraints.maxWidth,
          deviceType: DeviceData.getDeviceType(defaultTargetPlatform),
          screenType: DeviceData.getScreenType(mediaQueryData),
          safeAreaTop: mediaQueryData.padding.top,
          safeAreaBottom: mediaQueryData.padding.bottom,
          safeAreaLeft: mediaQueryData.padding.left,
          safeAreaRight: mediaQueryData.padding.right,
          pixelRatio: View.of(context).devicePixelRatio,
          aspectRatio: constraints
              .constrainDimensions(
                constraints.maxWidth,
                constraints.maxHeight,
              )
              .aspectRatio,
          textScaleFactor: textScaleFactor,
          isRTL: Directionality.of(context) == TextDirection.rtl,
        );

        return builder(
          context,
          deviceInfo,
        );
      },
    );
  }
}
