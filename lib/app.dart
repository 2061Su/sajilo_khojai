
import 'package:material_ui/material_ui.dart';
import 'package:sajilo_khojai/pages/splash_page.dart';
import 'package:sajilo_khojai/theme/app_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sajilo Khojai',
      theme: AppTheme.lightTheme,
      home: const SplashPage(),
    );
  }
}