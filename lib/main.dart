import 'package:flutter/material.dart';
import 'package:flutter_car_installment_app/views/splash_screen_ui.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const CarInstallmentApp());
}

class CarInstallmentApp extends StatefulWidget {
  const CarInstallmentApp({super.key});

  @override
  State<CarInstallmentApp> createState() => _CarInstallmentAppState();
}

class _CarInstallmentAppState extends State<CarInstallmentApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'คำนวณงวดรถ',
      home: const SplashScreenUi(),
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF031927)),
        fontFamily: GoogleFonts.kanit().fontFamily,
        useMaterial3: true,
      ),
    );
  }
}
