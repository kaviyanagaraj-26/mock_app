import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/welcome_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const CharivaRoot());
}

class CharivaRoot extends StatelessWidget {
  const CharivaRoot({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CHARIVA',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: const WelcomeScreen(),
    );
  }
}
