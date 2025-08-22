import 'package:flutter/material.dart';
import 'config/app_routes.dart';
import 'config/app_themes.dart';
import 'features/calendar/screens/calendar_screen.dart';

void main() {
  runApp(const CalendarApp());
}

class CalendarApp extends StatelessWidget {
  const CalendarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calendar App',
      debugShowCheckedModeBanner: false,
      theme: AppThemes.lightTheme,
      initialRoute: AppRoutes.calendar,
      routes: {
        AppRoutes.calendar: (context) => const CalendarScreen(),
      },
    );
  }
}
