import '../models/device_data.dart';
import '../enums/device_type_enums.dart';

/// Get platform-specific values
/// Returns different values based on the current platform
T platformValue<T>({
  required T fallback,
  T? mobile,
  T? ios,
  T? web,
  T? android,
  T? windows,
  T? macos,
  T? linux,
  T? fuchsia,
}) {
  switch (DeviceData.deviceType) {
    case DeviceType.mobile:
      return android ?? mobile ?? fallback;
    case DeviceType.ios:
      return ios ?? mobile ?? fallback;
    case DeviceType.web:
      return web ?? fallback;
    case DeviceType.windows:
      return windows ?? fallback;
    case DeviceType.macOs:
      return macos ?? fallback;
    case DeviceType.linux:
      return linux ?? fallback;
    case DeviceType.fuchsia:
      return fuchsia ?? fallback;
  }
}

/// Extension for platform-specific values on any type
extension PlatformValueExtension<T> on T {
  /// Get platform-specific value with this as fallback
  T platform({
    T? mobile,
    T? ios,
    T? web,
    T? android,
    T? windows,
    T? macos,
    T? linux,
    T? fuchsia,
  }) {
    return platformValue<T>(
      fallback: this,
      mobile: mobile,
      ios: ios,
      web: web,
      android: android,
      windows: windows,
      macos: macos,
      linux: linux,
      fuchsia: fuchsia,
    );
  }
}

/// Check if current platform matches
class Platform {
  static bool get isMobile => DeviceData.deviceType == DeviceType.mobile;
  static bool get isIOS => DeviceData.deviceType == DeviceType.ios;
  static bool get isWeb => DeviceData.deviceType == DeviceType.web;
  static bool get isWindows => DeviceData.deviceType == DeviceType.windows;
  static bool get isMacOS => DeviceData.deviceType == DeviceType.macOs;
  static bool get isLinux => DeviceData.deviceType == DeviceType.linux;
  static bool get isFuchsia => DeviceData.deviceType == DeviceType.fuchsia;

  /// Check if running on any mobile platform (Android or iOS)
  static bool get isAnyMobile => isMobile || isIOS;

  /// Check if running on any desktop platform
  static bool get isDesktop => isWindows || isMacOS || isLinux;
}
