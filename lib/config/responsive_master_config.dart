import 'package:flutter/material.dart';

/// Configuration class for ResponsiveMaster package
/// Allows customization of breakpoints, safe area behavior, and more
class ResponsiveMasterConfig {
  /// Breakpoint for mobile devices (width < mobileBreakpoint)
  final double mobileBreakpoint;

  /// Breakpoint for tablet devices (mobileBreakpoint <= width < tabletBreakpoint)
  final double tabletBreakpoint;

  /// Breakpoint for desktop devices (width >= desktopBreakpoint)
  final double desktopBreakpoint;

  /// Whether to include safe area insets in calculations
  final bool includeSafeArea;

  /// Whether to respect system text scaling factor
  final bool respectTextScaleFactor;

  /// Whether to enable debug mode
  final bool debugMode;

  /// Whether to enable caching for better performance
  final bool enableCaching;

  /// Custom design width for scaling (like in flutter_screenutil)
  final double? designWidth;

  /// Custom design height for scaling (like in flutter_screenutil)
  final double? designHeight;

  /// Whether to allow font scaling past accessibility limits
  final bool allowFontScalingBeyondLimit;

  /// Maximum text scale factor (for accessibility)
  final double maxTextScaleFactor;

  /// Minimum text scale factor
  final double minTextScaleFactor;

  const ResponsiveMasterConfig({
    this.mobileBreakpoint = 650,
    this.tabletBreakpoint = 1100,
    this.desktopBreakpoint = 1920,
    this.includeSafeArea = true,
    this.respectTextScaleFactor = true,
    this.debugMode = false,
    this.enableCaching = true,
    this.designWidth,
    this.designHeight,
    this.allowFontScalingBeyondLimit = false,
    this.maxTextScaleFactor = 2.0,
    this.minTextScaleFactor = 0.5,
  })  : assert(mobileBreakpoint < tabletBreakpoint,
            'mobileBreakpoint must be less than tabletBreakpoint'),
        assert(tabletBreakpoint < desktopBreakpoint,
            'tabletBreakpoint must be less than desktopBreakpoint'),
        assert(maxTextScaleFactor > minTextScaleFactor,
            'maxTextScaleFactor must be greater than minTextScaleFactor');

  static ResponsiveMasterConfig? _instance;

  /// Get the current configuration instance
  static ResponsiveMasterConfig get instance =>
      _instance ?? const ResponsiveMasterConfig();

  /// Configure ResponsiveMaster with custom settings
  /// Must be called before using ResponsiveMaster widgets
  static void configure(ResponsiveMasterConfig config) {
    _instance = config;
    if (config.debugMode) {
      debugPrint('🎯 ResponsiveMaster configured with:');
      debugPrint('   Mobile: < ${config.mobileBreakpoint}');
      debugPrint(
          '   Tablet: ${config.mobileBreakpoint} - ${config.tabletBreakpoint}');
      debugPrint('   Desktop: >= ${config.desktopBreakpoint}');
      debugPrint('   Safe Area: ${config.includeSafeArea}');
      debugPrint('   Text Scaling: ${config.respectTextScaleFactor}');
      debugPrint('   Caching: ${config.enableCaching}');
    }
  }

  /// Reset configuration to default
  static void reset() {
    _instance = null;
  }

  /// Create a copy with modified values
  ResponsiveMasterConfig copyWith({
    double? mobileBreakpoint,
    double? tabletBreakpoint,
    double? desktopBreakpoint,
    bool? includeSafeArea,
    bool? respectTextScaleFactor,
    bool? debugMode,
    bool? enableCaching,
    double? designWidth,
    double? designHeight,
    bool? allowFontScalingBeyondLimit,
    double? maxTextScaleFactor,
    double? minTextScaleFactor,
  }) {
    return ResponsiveMasterConfig(
      mobileBreakpoint: mobileBreakpoint ?? this.mobileBreakpoint,
      tabletBreakpoint: tabletBreakpoint ?? this.tabletBreakpoint,
      desktopBreakpoint: desktopBreakpoint ?? this.desktopBreakpoint,
      includeSafeArea: includeSafeArea ?? this.includeSafeArea,
      respectTextScaleFactor:
          respectTextScaleFactor ?? this.respectTextScaleFactor,
      debugMode: debugMode ?? this.debugMode,
      enableCaching: enableCaching ?? this.enableCaching,
      designWidth: designWidth ?? this.designWidth,
      designHeight: designHeight ?? this.designHeight,
      allowFontScalingBeyondLimit:
          allowFontScalingBeyondLimit ?? this.allowFontScalingBeyondLimit,
      maxTextScaleFactor: maxTextScaleFactor ?? this.maxTextScaleFactor,
      minTextScaleFactor: minTextScaleFactor ?? this.minTextScaleFactor,
    );
  }
}
