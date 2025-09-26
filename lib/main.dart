import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'splash_onboarding.dart';
import 'app_theme.dart';

void main() {
  runApp(DevicePreview(enabled: true, builder: (context) => MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      useInheritedMediaQuery: true, // makes DevicePreview sizes propagate
      builder: DevicePreview.appBuilder,
      title: 'homeus',
      theme: AppTheme.light(),
      home: const SplashScreen(),
    );
  }
}