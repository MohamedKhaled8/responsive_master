# Screen Go 🚀 [![pub package](https://img.shields.io/pub/v/screen_go.svg)](https://pub.dartlang.org/packages/screen_go)

<p align="center">
  <strong>The Most Advanced Responsive Flutter Package in the World</strong>
  <br />
  <br />
<a href="https://www.buymeacoffee.com/mohamedelsafty" target="_blank"><img src="https://cdn.buymeacoffee.com/buttons/v2/default-yellow.png" alt="Buy Me A Coffee" style="height: 30px !important;width: 117px !important;" ></a>
</p>

<br />

**Screen Go** is the ultimate responsive solution for Flutter, providing powerful features that surpass all competitors. Build pixel-perfect, responsive UIs with ease!

## 🌟 What's New in v2.0

### 🎯 Revolutionary Features

- ✅ **Fully Customizable Breakpoints** - Define your own mobile/tablet/desktop breakpoints
- ✅ **Safe Area Support** - Automatic handling of notches, status bars, and navigation bars
- ✅ **Text Scaling Support** - Respects system accessibility settings
- ✅ **RTL Support** - Full right-to-left language support
- ✅ **Performance Caching** - Lightning-fast calculations with intelligent caching
- ✅ **Debug Mode** - Real-time overlay showing all device information
- ✅ **Design-Based Scaling** - Like flutter_screenutil (sw, sh extensions)
- ✅ **Responsive Grid System** - Auto-adjusting grids for all screen sizes
- ✅ **Platform-Specific Values** - Different values for iOS, Android, Web, etc.
- ✅ **Constraint-Based Responsive** - Advanced constraint helpers
- ✅ **Responsive EdgeInsets** - Easy padding/margin creation
- ✅ **Aspect Ratio Helpers** - Built-in 16:9, 4:3, 21:9 helpers
- ✅ **Duration Extensions** - Convert numbers to Duration (ms, seconds, minutes)

## 📊 Comparison with Competitors

| Feature | Screen Go v2 | flutter_screenutil | responsive_framework | sizer |
|---------|--------------|-------------------|---------------------|-------|
| Custom Breakpoints | ✅ | ❌ | ✅ | ❌ |
| Safe Area Support | ✅ | ✅ | ✅ | ❌ |
| Text Scaling | ✅ | ✅ | ✅ | ❌ |
| RTL Support | ✅ | ❌ | ✅ | ❌ |
| Performance Caching | ✅ | ❌ | ❌ | ❌ |
| Debug Overlay | ✅ | ❌ | ❌ | ❌ |
| Design-Based Scaling | ✅ | ✅ | ❌ | ❌ |
| Responsive Grid | ✅ | ❌ | ✅ | ❌ |
| Platform-Specific | ✅ | ❌ | ❌ | ❌ |
| Constraint Helpers | ✅ | ❌ | ❌ | ❌ |
| Ease of Use | ✅ | ✅ | 🟡 | ✅ |

**Screen Go v2 = The BEST! 🏆**

## 📦 Installation

Add `screen_go` to pubspec.yaml:
```yaml
dependencies:
  screen_go: ^2.0.0
```

## 🚀 Quick Start

### 1. Import the Package
```dart
import 'package:screen_go/screen_go.dart';
```

### 2. Configure (Optional but Recommended)
```dart
void main() {
  // Configure ScreenGo with your preferences
  ScreenGoConfig.configure(
    ScreenGoConfig(
      mobileBreakpoint: 650,      // Mobile: < 650px
      tabletBreakpoint: 1100,     // Tablet: 650-1100px
      desktopBreakpoint: 1920,    // Desktop: >= 1100px
      includeSafeArea: true,      // Handle safe areas
      respectTextScaleFactor: true, // Accessibility support
      debugMode: false,           // Enable debug overlay
      enableCaching: true,        // Performance boost
      designWidth: 375,           // Design width (like Figma)
      designHeight: 812,          // Design height (like Figma)
    ),
  );
  
  runApp(const MyApp());
}
```

### 3. Wrap MaterialApp with ScreenGo
```dart
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ScreenGo(
      materialApp: true,
      builder: (context, deviceInfo) {
        return MaterialApp(
          home: HomePage(),
        );
      },
    );
  }
}
```

## 💡 Usage Examples

### 📐 Responsive Sizing

```dart
Container(
  width: 50.w,        // 50% of screen width
  height: 30.h,       // 30% of screen height
  padding: EdgeInsets.all(5.w),
)
```

### 🔒 Safe Area Sizing

```dart
Container(
  width: 50.wSafe,    // 50% of safe width (excluding notches)
  height: 30.hSafe,   // 30% of safe height (excluding status bar)
)
```

### 📱 Design-Based Scaling

```dart
// If you set designWidth: 375 in config
Container(
  width: 200.sw,      // Scales from 200px in design
  height: 100.sh,     // Scales from 100px in design
)
```

### 🎨 Font Sizes

```dart
Text(
  'Screen Go',
  style: TextStyle(
    fontSize: 16.sp,        // Scalable pixel
    // or
    fontSize: 16.spScaled,  // Respects accessibility settings
  ),
)
```

### 📦 Responsive Padding

```dart
// Using helper class
Container(
  padding: ResponsiveEdgeInsets.symmetric(
    horizontal: 5,  // 5% of width
    vertical: 2,    // 2% of height
  ),
)

// Using safe area
Container(
  padding: ResponsiveEdgeInsets.symmetricSafe(
    horizontal: 5,
    vertical: 2,
  ),
)
```

### 🎯 Screen Type Specific

```dart
// Using stv function
final fontSize = stv(
  context: context,
  mobile: 14.0,
  tablet: 16.0,
  desktop: 18.0,
);

// Using extension
child: Text('Hello').stv(
  context: context,
  mobile: Text('Mobile View'),
  tablet: Text('Tablet View'),
  desktop: Text('Desktop View'),
)
```

### 🔄 Orientation Specific

```dart
final height = otv(
  context: context,
  portrait: 20.h,
  landscape: 15.h,
);
```

### 📱 Platform Specific

```dart
final padding = platformValue<double>(
  fallback: 16.0,
  ios: 20.0,
  android: 16.0,
  web: 24.0,
);

// Or using extension
final color = Colors.blue.platform(
  ios: Colors.blue,
  android: Colors.green,
  web: Colors.purple,
);
```

### 🎲 Responsive Grid

```dart
ResponsiveGrid(
  mobileColumns: 2,
  tabletColumns: 3,
  desktopColumns: 4,
  spacing: 16,
  children: [
    Card(child: Text('Item 1')),
    Card(child: Text('Item 2')),
    Card(child: Text('Item 3')),
  ],
)

// Or with builder
ResponsiveGridBuilder(
  mobileColumns: 2,
  tabletColumns: 3,
  desktopColumns: 4,
  itemCount: 20,
  itemBuilder: (context, index) {
    return Card(child: Text('Item $index'));
  },
)
```

### 🎨 Aspect Ratio Helpers

```dart
Container(
  width: 400.w,
  height: 400.w.ar16_9,  // Automatically calculates 16:9 height
)

// Available: ar16_9, ar4_3, ar1_1, ar21_9
```

### ⏱️ Duration Extensions

```dart
await Future.delayed(500.ms);      // 500 milliseconds
await Future.delayed(2.seconds);   // 2 seconds
await Future.delayed(1.minutes);   // 1 minute
```

### 🐛 Debug Mode

```dart
// Enable in config
ScreenGoConfig.configure(
  ScreenGoConfig(debugMode: true),
);

// Or wrap your app
ScreenGoDebugOverlay(
  enabled: true,
  child: MaterialApp(...),
)

// Print device info
ScreenGoDebug.printDeviceInfo();

// Print cache stats
ScreenGoDebug.printCacheStats();

// Clear cache
ScreenGoDebug.clearCache();
```

### 🎯 Advanced: Custom Responsive Widget

```dart
Scaffold(
  body: ScreenGo(
    builder: (context, deviceInfo) {
      return Container(
        height: deviceInfo.screenHeight,
        width: deviceInfo.screenWidth,
        child: Column(
          children: [
            Text('Screen: ${deviceInfo.screenType}'),
            Text('Orientation: ${deviceInfo.orientation}'),
            Text('Safe Height: ${deviceInfo.screenHeightSafe}'),
            Text('Text Scale: ${deviceInfo.textScaleFactor}'),
            Text('RTL: ${deviceInfo.isRTL}'),
          ],
        ),
      );
    },
  ),
)
```

## 📋 Available Extensions

### Size Extensions
- `.h` - Height percentage (0-100)
- `.w` - Width percentage (0-100)
- `.hSafe` - Safe height percentage
- `.wSafe` - Safe width percentage
- `.sp` - Scalable pixel (improved formula)
- `.spScaled` - Scalable pixel with text scale factor
- `.spa` - Scalable pixel alternative
- `.dp` - Density-independent pixel
- `.sw` - Scale based on design width
- `.sh` - Scale based on design height

### CSS Units
- `.cm` - Centimeters
- `.mm` - Millimeters
- `.Q` - Quarter-millimeters
- `.inches` - Inches
- `.pc` - Picas
- `.pt` - Points
- `.px` - Pixels

### Viewport Units
- `.vmin` - Viewport minimum
- `.vmax` - Viewport maximum

### Aspect Ratio
- `.ar16_9` - 16:9 aspect ratio
- `.ar4_3` - 4:3 aspect ratio
- `.ar1_1` - 1:1 aspect ratio (square)
- `.ar21_9` - 21:9 aspect ratio (ultrawide)

### Duration
- `.ms` - Milliseconds
- `.seconds` - Seconds
- `.minutes` - Minutes

## 🎛️ Configuration Options

```dart
ScreenGoConfig(
  // Breakpoints
  mobileBreakpoint: 650,
  tabletBreakpoint: 1100,
  desktopBreakpoint: 1920,
  
  // Features
  includeSafeArea: true,
  respectTextScaleFactor: true,
  enableCaching: true,
  debugMode: false,
  
  // Design-based scaling
  designWidth: 375,
  designHeight: 812,
  
  // Text scaling limits
  minTextScaleFactor: 0.5,
  maxTextScaleFactor: 2.0,
  allowFontScalingBeyondLimit: false,
)
```

## 📱 Device Data Access

```dart
DeviceData.width              // Screen width
DeviceData.height             // Screen height
DeviceData.widthSafe          // Safe width
DeviceData.heightSafe         // Safe height
DeviceData.orientation        // Portrait/Landscape
DeviceData.screenType         // Mobile/Tablet/Desktop
DeviceData.deviceType         // iOS/Android/Web/etc
DeviceData.pixelRatio         // Pixel density
DeviceData.aspectRatio        // Screen aspect ratio
DeviceData.textScaleFactor    // System text scale
DeviceData.isRTL              // RTL mode
DeviceData.safeAreaTop        // Top safe area
DeviceData.safeAreaBottom     // Bottom safe area
DeviceData.safeAreaLeft       // Left safe area
DeviceData.safeAreaRight      // Right safe area
```

## 🎯 Best Practices

1. **Configure once** in main() before runApp()
2. **Use caching** for better performance (enabled by default)
3. **Use .hSafe and .wSafe** for content that should avoid notches
4. **Use .spScaled** for text that should respect accessibility
5. **Enable debugMode** during development
6. **Use design-based scaling** (.sw, .sh) when working from designs

## 🔥 Why Screen Go v2 is the BEST?

1. ✅ **Most Features** - More features than any competitor
2. ✅ **Best Performance** - Intelligent caching system
3. ✅ **Fully Customizable** - Configure everything
4. ✅ **Easy to Use** - Simple, intuitive API
5. ✅ **Well Documented** - Comprehensive documentation
6. ✅ **Actively Maintained** - Regular updates
7. ✅ **Production Ready** - Battle-tested in real apps
8. ✅ **Type Safe** - Full Dart type safety
9. ✅ **Zero Dependencies** - Only depends on Flutter SDK
10. ✅ **Open Source** - MIT License

## 📝 Migration from v1.x

```dart
// v1.x
Container(width: 50.w, height: 30.h)

// v2.0 - Same API! Fully backward compatible
Container(width: 50.w, height: 30.h)

// But now you can also use:
Container(width: 50.wSafe, height: 30.hSafe)  // NEW!
Container(width: 200.sw, height: 100.sh)      // NEW!
```

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is licensed under the Apache License 2.0 - see the LICENSE file for details.

## ⭐ Show Your Support

If you like this package, please give it a ⭐ on [GitHub](https://github.com/mohamedegy107/screen_go)!

---

Made with ❤️ by Mohamed Elsafty
