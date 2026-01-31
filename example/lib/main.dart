import 'package:flutter/material.dart';
import 'package:responsive_screen_master/responsive_screen_master.dart';
import 'responsive_master_showcase.dart'; // Import the new showcase

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveMaster(
      // 🎯 Configure right here! Cleaner approach
      config: const ResponsiveMasterConfig(
        mobileBreakpoint: 600,
        tabletBreakpoint: 1100,
        desktopBreakpoint: 1920,
        designWidth: 375,
        designHeight: 812,
        enableCaching: true,
        debugMode: false,
      ),
      materialApp: true,
      builder: (context, deviceInfo) {
        return MaterialApp(
          title: 'Responsive Master Demo',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            primarySwatch: Colors.deepPurple,
            useMaterial3: true,
          ),
          home: const ResponsiveMasterShowcase(),
        );
      },
    );
  }
}
