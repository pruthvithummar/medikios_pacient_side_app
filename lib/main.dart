import 'package:flutter/material.dart';
import 'screens/language_selection_screen.dart';
import 'screens/check_in_screen.dart';
import 'screens/privacy_consent_screen.dart';
import 'screens/voice_capture_screen.dart';
import 'screens/document_scanner_screen.dart';
import 'screens/review_summary_screen.dart';
import 'screens/confirmation_screen.dart';

void main() {
  runApp(const MediKioskApp());
}

class MediKioskApp extends StatelessWidget {
  const MediKioskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MediKiosk',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00796B), // Medical Teal
          primary: const Color(0xFF00796B),
          onPrimary: Colors.white,
          secondary: const Color(0xFF004D40),
          surface: Colors.white,
          background: const Color(0xFFF5F7F8),
        ),
        textTheme: const TextTheme(
          displayLarge: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Color(0xFF263238),
          ),
          displayMedium: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: Color(0xFF455A64),
          ),
          bodyLarge: TextStyle(
            fontSize: 20,
            color: Color(0xFF263238),
          ),
        ),
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(double.infinity, 72),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            textStyle: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LanguageSelectionScreen(),
        '/check-in': (context) => const CheckInScreen(),
        '/privacy': (context) => const PrivacyConsentScreen(),
        '/voice-capture': (context) => const VoiceCaptureScreen(),
        '/document-scanner': (context) => const DocumentScannerScreen(),
        '/review-summary': (context) => const ReviewSummaryScreen(),
        '/confirmation': (context) => const ConfirmationScreen(),
      },
    );
  }
}
