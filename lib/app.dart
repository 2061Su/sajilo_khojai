
import 'package:flutter/material.dart';
import 'package:sajilo_khojai/pages/splash_page.dart';


class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashPage(),
      );
  }
}