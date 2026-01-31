// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:responsive_screen_master/responsive_screen_master.dart';

void main() {
  // 🎯 Configure ResponsiveMaster with custom settings
  ResponsiveMasterConfig.configure(
    const ResponsiveMasterConfig(
      mobileBreakpoint: 650,
      tabletBreakpoint: 1100,
      desktopBreakpoint: 1920,
      includeSafeArea: true,
      respectTextScaleFactor: true,
      debugMode: false, // Set to true to see debug overlay
      enableCaching: true,
      designWidth: 375, // Your design width (e.g., from Figma)
      designHeight: 812, // Your design height
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveMaster(
      materialApp: true,
      builder: (context, deviceInfo) {
        return MaterialApp(
          title: 'Responsive Master Demo',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.deepPurple,
              brightness: Brightness.light,
            ),
            useMaterial3: true,
            cardTheme: const CardThemeData(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(12)),
              ),
            ),
          ),
          home: const ResponsiveMasterShowcase(),
        );
      },
    );
  }
}

class ResponsiveMasterShowcase extends StatefulWidget {
  const ResponsiveMasterShowcase({super.key});

  @override
  State<ResponsiveMasterShowcase> createState() =>
      _ResponsiveMasterShowcaseState();
}

class _ResponsiveMasterShowcaseState extends State<ResponsiveMasterShowcase> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Responsive Master Showcase'),
        centerTitle: true,
        elevation: 0,
      ),
      body: ListView(
        padding: ResponsiveEdgeInsets.symmetric(horizontal: 4, vertical: 2),
        children: [
          // 📱 Device Info Section
          const _DeviceInfoSection(),
          SizedBox(height: 2.h),

          // 📐 Responsive Sizing Demo
          const _ResponsiveSizingSection(),
          SizedBox(height: 2.h),

          // 🔒 Safe Area Demo
          const _SafeAreaSection(),
          SizedBox(height: 2.h),

          // 🎨 Font Sizes Demo
          const _FontSizesSection(),
          SizedBox(height: 2.h),

          // 🎯 Screen Type Specific
          const _ScreenTypeSection(),
          SizedBox(height: 2.h),

          // 🔄 Orientation Specific
          const _OrientationSection(),
          SizedBox(height: 2.h),

          // 🎲 Responsive Grid
          const _ResponsiveGridSection(),
          SizedBox(height: 2.h),

          // 🎨 Aspect Ratio Demo
          const _AspectRatioSection(),
          SizedBox(height: 2.h),

          // 📦 Responsive Padding Demo
          const _ResponsivePaddingSection(),
          SizedBox(height: 2.h),

          // 📱 Platform Specific
          const _PlatformSpecificSection(),
          SizedBox(height: 4.h),
        ],
      ),
    );
  }
}

// Separate widgets for better performance and code organization

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 1.h),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}

class _DeviceInfoSection extends StatelessWidget {
  const _DeviceInfoSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionTitle('Device Information'),
        ResponsiveMaster(
          builder: (context, deviceInfo) {
            return Card(
              child: Padding(
                padding: ResponsiveEdgeInsets.all(3),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _InfoRow('Screen Type', deviceInfo.screenType.name),
                    _InfoRow('Device Type', deviceInfo.deviceType.name),
                    _InfoRow('Orientation', deviceInfo.orientation.name),
                    _InfoRow('Width',
                        '${deviceInfo.screenWidth.toStringAsFixed(1)} px'),
                    _InfoRow('Height',
                        '${deviceInfo.screenHeight.toStringAsFixed(1)} px'),
                    _InfoRow('Safe Width',
                        '${deviceInfo.screenWidthSafe.toStringAsFixed(1)} px'),
                    _InfoRow('Safe Height',
                        '${deviceInfo.screenHeightSafe.toStringAsFixed(1)} px'),
                    _InfoRow('Text Scale',
                        deviceInfo.textScaleFactor.toStringAsFixed(2)),
                    _InfoRow('RTL Mode', deviceInfo.isRTL ? 'Yes' : 'No'),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 0.5.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 12.sp,
              color: Colors.grey.shade700,
            ),
          ),
        ],
      ),
    );
  }
}

class _ResponsiveSizingSection extends StatelessWidget {
  const _ResponsiveSizingSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionTitle('Responsive Sizing'),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _DemoBox('25.w x 10.h', 25.w, 10.h, Colors.blue),
            _DemoBox('20.w x 10.h', 20.w, 10.h, Colors.green),
            _DemoBox('15.w x 10.h', 15.w, 10.h, Colors.orange),
          ],
        ),
      ],
    );
  }
}

class _SafeAreaSection extends StatelessWidget {
  const _SafeAreaSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionTitle('Safe Area Sizing'),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _DemoBox('25.wSafe\n10.hSafe', 25.wSafe, 10.hSafe, Colors.purple),
            _DemoBox('20.wSafe\n10.hSafe', 20.wSafe, 10.hSafe, Colors.teal),
          ],
        ),
      ],
    );
  }
}

class _DemoBox extends StatelessWidget {
  final String label;
  final double width;
  final double height;
  final Color color;

  const _DemoBox(this.label, this.width, this.height, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color.withOpacity(0.3),
        border: Border.all(color: color, width: 2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(
          label,
          style: TextStyle(
            fontSize: 10.sp,
            fontWeight: FontWeight.bold,
            color: color.withOpacity(0.8),
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

class _FontSizesSection extends StatelessWidget {
  const _FontSizesSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionTitle('Responsive Font Sizes'),
        Card(
          child: Padding(
            padding: ResponsiveEdgeInsets.all(3),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('12.sp Font', style: TextStyle(fontSize: 12.sp)),
                SizedBox(height: 0.5.h),
                Text('14.sp Font', style: TextStyle(fontSize: 14.sp)),
                SizedBox(height: 0.5.h),
                Text('16.sp Font', style: TextStyle(fontSize: 16.sp)),
                SizedBox(height: 0.5.h),
                Text('18.sp Font', style: TextStyle(fontSize: 18.sp)),
                SizedBox(height: 0.5.h),
                Text('20.sp Font', style: TextStyle(fontSize: 20.sp)),
                SizedBox(height: 1.h),
                Text(
                  '16.spScaled (Accessibility)',
                  style: TextStyle(fontSize: 16.spScaled, color: Colors.green),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ScreenTypeSection extends StatelessWidget {
  const _ScreenTypeSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionTitle('Screen Type Specific'),
        Container(
          width: double.infinity,
          padding: ResponsiveEdgeInsets.all(3),
          decoration: BoxDecoration(
            color: stv(
              context: context,
              mobile: Colors.blue.shade100,
              tablet: Colors.green.shade100,
              desktop: Colors.purple.shade100,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            stv(
              context: context,
              mobile: '📱 Mobile View',
              tablet: '📱 Tablet View',
              desktop: '🖥️ Desktop View',
            ),
            style: TextStyle(
              fontSize: stv(
                context: context,
                mobile: 14.sp,
                tablet: 16.sp,
                desktop: 18.sp,
              ),
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}

class _OrientationSection extends StatelessWidget {
  const _OrientationSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionTitle('Orientation Specific'),
        Container(
          width: double.infinity,
          height: otv(
            context: context,
            portrait: 15.h,
            landscape: 25.h,
          ),
          decoration: BoxDecoration(
            color: Colors.orange.shade100,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              otv(
                context: context,
                portrait: '📱 Portrait Mode\nHeight: 15.h',
                landscape: '📱 Landscape Mode\nHeight: 25.h',
              ),
              style: TextStyle(fontSize: 14.sp),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );
  }
}

class _ResponsiveGridSection extends StatelessWidget {
  const _ResponsiveGridSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionTitle('Responsive Grid'),
        SizedBox(
          height: 40.h,
          child: ResponsiveGrid(
            mobileColumns: 2,
            tabletColumns: 3,
            desktopColumns: 4,
            spacing: 16,
            children: List.generate(
              8,
              (index) => _GridItem(index),
            ),
          ),
        ),
      ],
    );
  }
}

class _GridItem extends StatelessWidget {
  final int index;

  const _GridItem(this.index);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.primaries[index % Colors.primaries.length],
      child: Center(
        child: Text(
          'Item ${index + 1}',
          style: TextStyle(
            color: Colors.white,
            fontSize: 14.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class _AspectRatioSection extends StatelessWidget {
  const _AspectRatioSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionTitle('Aspect Ratio Helpers'),
        _AspectRatioBox(
          width: 80.w,
          height: 80.w.ar16_9,
          color: Colors.blue.shade200,
          label: '16:9 Aspect Ratio',
        ),
        SizedBox(height: 2.h),
        _AspectRatioBox(
          width: 60.w,
          height: 60.w.ar1_1,
          color: Colors.green.shade200,
          label: '1:1 Square',
        ),
      ],
    );
  }
}

class _AspectRatioBox extends StatelessWidget {
  final double width;
  final double height;
  final Color color;
  final String label;

  const _AspectRatioBox({
    required this.width,
    required this.height,
    required this.color,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Text(
          label,
          style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}

class _ResponsivePaddingSection extends StatelessWidget {
  const _ResponsivePaddingSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionTitle('Responsive Padding'),
        _PaddingDemo(
          padding: ResponsiveEdgeInsets.symmetric(horizontal: 5, vertical: 2),
          color: Colors.purple.shade100,
          label: 'Symmetric Padding\nH: 5%, V: 2%',
        ),
        SizedBox(height: 2.h),
        _PaddingDemo(
          padding: ResponsiveEdgeInsets.all(4),
          color: Colors.teal.shade100,
          label: 'All Sides Padding: 4%',
        ),
      ],
    );
  }
}

class _PaddingDemo extends StatelessWidget {
  final EdgeInsets padding;
  final Color color;
  final String label;

  const _PaddingDemo({
    required this.padding,
    required this.color,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: TextStyle(fontSize: 14.sp),
        textAlign: TextAlign.center,
      ),
    );
  }
}

class _PlatformSpecificSection extends StatelessWidget {
  const _PlatformSpecificSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionTitle('Platform Specific Values'),
        Container(
          width: double.infinity,
          padding: ResponsiveEdgeInsets.all(3),
          decoration: BoxDecoration(
            color: platformValue<Color>(
              fallback: Colors.grey.shade200,
              mobile: Colors.green.shade100,
              ios: Colors.blue.shade100,
              web: Colors.purple.shade100,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            'Platform: ${DeviceData.deviceType.name}\n'
            'Color changes based on platform',
            style: TextStyle(fontSize: 14.sp),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
