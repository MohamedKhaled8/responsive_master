# 🚀 Responsive Master

**The Ultimate Flutter Responsiveness Package**
*Responsive Master is the renamed and upgraded version of ScreenGo.*

[![Pub Version](https://img.shields.io/pub/v/responsive_master)](https://pub.dev/packages/responsive_master)
[![Platform](https://img.shields.io/badge/platform-flutter-blue)](https://flutter.io)
[![License](https://img.shields.io/badge/license-MIT-blue.svg)](https://opensource.org/licenses/MIT)

## 🌟 Why Responsive Master?
Responsive Master is designed to be the "Master" solution for all your responsive needs. It combines the best features of `flutter_screenutil`, `responsive_framework`, and `sizer` into one powerful, high-performance package.

👉 **[Read Comparison in Arabic / اقرأ المقارنة بالعربي](COMPARISON_AR.md)**
👉 **[Usage Guide / دليل الاستخدام](USAGE_GUIDE_AR.md)**

## ✨ Key Features
- **Performance First**: Smart caching system to minimize calculations.
- **Full Customization**: Configure your own breakpoints for Mobile, Tablet, and Desktop.
- **Safe Area Aware**: Special extensions (`.hSafe`, `.wSafe`) that automatically handle notches and safe areas.
- **Desktop & Web Ready**: Not just for mobile! Includes grid systems and resizing logic for big screens.
- **Accessibility Friendly**: Respects user's font size settings with `.spScaled`.
- **Developer Experience**: Includes a built-in Debug Overlay to visualize device info in real-time.

## 📦 Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  responsive_master: ^2.0.0
```

## 🚀 Quick Start

### 1. Configure in `main.dart`

```dart
void main() {
  ResponsiveMasterConfig.configure(
    const ResponsiveMasterConfig(
      mobileBreakpoint: 600,
      tabletBreakpoint: 1100,
      desktopBreakpoint: 1920,
      designWidth: 375,  // e.g. Figma Design Width
      designHeight: 812, // e.g. Figma Design Height
    ),
  );
  runApp(const MyApp());
}
```

### 2. Wrap your App

```dart
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ResponsiveMaster(
      materialApp: true,
      builder: (context, deviceInfo) {
        return MaterialApp(
          home: HomeScreen(),
        );
      },
    );
  }
}
```

### 3. Use Extensions

```dart
// Percentage
Container(
  width: 50.w,    // 50% of screen width
  height: 20.h,   // 20% of screen height
);

// Design Scaling
Container(
  width: 100.sw,  // 100 scaled width units (based on design)
);

// Font Size
Text(
  'Hello World',
  style: TextStyle(fontSize: 16.spScaled), // Respects accessibility
);

// Safe Area
Container(
  height: 100.hSafe, // 100% of SAFE height (excluding notch)
);
```

### 4. Responsive Layouts

```dart
// Different values for different screens
Padding(
  padding: EdgeInsets.all(
    stv(context: context, mobile: 10, tablet: 20, desktop: 30),
  ),
);

// Responsive Grid
ResponsiveGrid(
  mobileColumns: 2,
  tabletColumns: 4,
  desktopColumns: 6,
  children: [ ... ],
)
```

## 🛠️ Debug Overlay
Enable the debug overlay in config to see live device metrics:

```dart
ResponsiveMasterConfig.configure(
  const ResponsiveMasterConfig(
    debugMode: true, // Toggle this
    // ...
  ),
);
```

Only use `debugMode` in development!

## 📄 License
MIT License.
