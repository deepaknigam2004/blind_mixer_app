import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'styles.dart';
import 'screens/edit_profile_screen.dart';
import 'screens/blind_mixer_screen.dart';
import 'screens/blind_mixer_applied_screen.dart';

void main() {
  runApp(BlindMixerApp());
}

class BlindMixerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Blind Mixer Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.background,
        textTheme: GoogleFonts.poppinsTextTheme(),
        appBarTheme: AppBarTheme(
          elevation: 0,
          backgroundColor: AppColors.headerPink,
          centerTitle: true,
          titleTextStyle: appTitleStyle(18),
          iconTheme: IconThemeData(color: Colors.black87),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            padding: EdgeInsets.symmetric(vertical: 14, horizontal: 20),
            textStyle: TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (ctx) => BlindMixerScreen(),
        '/edit': (ctx) => EditProfileScreen(),
        '/applied': (ctx) => BlindMixerAppliedScreen(),
      },
    );
  }
}
