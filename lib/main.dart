import 'package:flutter/material.dart';
import 'package:weather_app_clean_arc/di/inject_module.dart';
import 'package:weather_app_clean_arc/presentation/weather_home/weather_home_page.dart';

void main() {
  configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Flutter Demo', home: WeatherHomePage());
  }
}
