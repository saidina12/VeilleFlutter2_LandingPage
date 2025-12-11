import 'package:flutter/material.dart';
import 'package:landing_widgets/theme/app_theme.dart';
import 'package:landing_widgets/widgets/hero_section.dart';
import 'package:landing_widgets/widgets/features_section.dart';
import 'package:landing_widgets/widgets/cta_section.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme(bool isDark) {
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Landing Page Flutter',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _themeMode,
      
      home: LandingPage( 
        themeMode: _themeMode,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}

class LandingPage extends StatelessWidget {
  final ThemeMode themeMode;
  final Function(bool) onToggleTheme;

  const LandingPage({
    super.key,
    required this.themeMode,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Widgets & Layouts'),
        actions: [
          
          Tooltip(
            message: themeMode == ThemeMode.dark ? 'Passer au mode clair' : 'Passer au mode sombre',
            child: Switch(
              value: themeMode == ThemeMode.dark,
              onChanged: onToggleTheme,
              activeColor: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      
      body: const SafeArea( 
        child: SingleChildScrollView( 
          child: Column(
            children: [
              HeroSection(),
              
              const FeaturesSection(), 
              const CtaSection(),
            ],
          ),
        ),
      ),
    );
  }
}