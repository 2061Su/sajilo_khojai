import 'package:material_ui/material_ui.dart';
import 'package:sajilo_khojai/theme/app_color.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    scaffoldBackgroundColor: AppColor.background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColor.primary,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColor.white,
      foregroundColor: AppColor.text,
      elevation: 0,
    ),
  );
}