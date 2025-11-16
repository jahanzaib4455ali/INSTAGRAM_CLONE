import 'package:flutter/material.dart';
import 'package:insta_clone/Widgets/uihelper.dart';

import '../Login/Login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(child: UiHelper.CustomImage(imgurl: 'instagram.png')),
          SizedBox(height: 10),
          Center(child: UiHelper.CustomImage(imgurl: 'Logo.png')),
        ],
      ),
    );
  }
}
