import 'package:flutter/widgets.dart';
import '../config/responsive_master_config.dart';
import '../enums/screen_type_enums.dart';

DeviceScreenType getScreenType(MediaQueryData mediaQuery) {
  final config = ResponsiveMasterConfig.instance;
  double width = mediaQuery.size.width;

  if (mediaQuery.orientation == Orientation.landscape) {
    width = mediaQuery.size.height;
  }

  if (width >= config.desktopBreakpoint) {
    return DeviceScreenType.desktop;
  } else if (width >= config.tabletBreakpoint) {
    return DeviceScreenType.tablet;
  } else {
    return DeviceScreenType.mobile;
  }
}
