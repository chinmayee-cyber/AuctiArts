
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:auctiarts/login_signup/signin_screen.dart';
import 'package:auctiarts/login_signup/signup_screen.dart';
import 'package:auctiarts/login_signup/home_screen.dart';
import 'package:auctiarts/login_signup/splash_screen.dart';
import 'package:auctiarts/login_signup/paintings_page.dart';
import 'package:auctiarts/login_signup/sculptures_page.dart';
import 'package:auctiarts/login_signup/photography_page.dart';
import 'package:auctiarts/login_signup/digital_art_page.dart';
import 'package:auctiarts/login_signup/artwork_details_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.purple),
      home: SplashScreen(),
      routes: {
        '/signin': (context) => SignInScreen(),
        '/signup': (context) => SignUpScreen(),
        '/home': (context) => HomeScreen(),
        '/paintings': (context) => PaintingsPage(),
        '/sculptures': (context) => SculpturesPage(),
        '/photography': (context) => PhotographyPage(),
        '/digitalArt': (context) => DigitalArtPage(),
      },
    );
  }
}
