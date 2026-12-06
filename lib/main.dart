import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:tontine_app/screens/splash_screen.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() async {
  await initializeDateFormatting('fr_FR', null);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      locale: const Locale('fr', 'FR'),

      supportedLocales: const [Locale('fr', 'FR'), Locale('en', 'US')],

      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      theme: ThemeData(
        fontFamily: 'Baloo',
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),

      home: SplashScreen(),
    );
  }
}


//https://github.com/borisADN/tontineApp-Mobile
