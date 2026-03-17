import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'logic/character_provider.dart';
import 'presentation/theme/app_theme.dart';
import 'presentation/screens/dashboard_screen.dart';
import 'presentation/screens/initial_survey_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CharacterProvider()),
      ],
      child: const NumLifeApp(),
    ),
  );
}

class NumLifeApp extends StatelessWidget {
  const NumLifeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Num-Life',
      theme: AppTheme.darkMedievalTheme,
      home: Consumer<CharacterProvider>(
        builder: (context, characterProvider, child) {
          if (!characterProvider.isInitialized) {
            return const InitialSurveyScreen();
          }
          return const DashboardScreen();
        },
      ),
    );
  }
}
