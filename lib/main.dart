import 'package:flutter/material.dart';
import 'Screens/BotoomNaV/Bottom_Nav.dart';
import 'Screens/Home/Home_Screnn.dart';
import 'Screens/Login/Login_screen.dart';
import 'Screens/Messages/Meassage_Screen.dart';
import 'Screens/Profile/Profile_Screen.dart';
import 'Screens/Search/Search_Screen.dart';
import 'Screens/SignUp/SignUp_Screen.dart';
import 'Screens/Splash/Splash_screen.dart';
import 'Screens/heart/Heart_Screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Instagram',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black, // Full black background
      ),

      home:  SplashScreen(),
    );
  }
}
