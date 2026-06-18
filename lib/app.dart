// lib/app.dart
import 'package:flutter/material.dart';
import 'core/routes/app_routes.dart';
import 'core/routes/route_names.dart';
import 'core/theme/app_theme.dart';
import 'core/services/language_service.dart';

class SmartStudentApp extends StatefulWidget {
  const SmartStudentApp({super.key});

  @override
  State<SmartStudentApp> createState() => _SmartStudentAppState();
}

class _SmartStudentAppState extends State<SmartStudentApp> {
  final LanguageService _langService = LanguageService();

  @override
  void initState() {
    super.initState();
    _langService.addListener(_onLanguageChange);
  }

  void _onLanguageChange() {
    setState(() {});
  }

  @override
  void dispose() {
    _langService.removeListener(_onLanguageChange);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Student',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: RouteNames.main,
      routes: AppRoutes.routes,
      builder: (context, child) {
        return Directionality(
          textDirection: _langService.textDirection,
          child: child!,
        );
      },
    );
  }
}
