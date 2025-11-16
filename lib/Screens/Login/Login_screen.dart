import 'package:flutter/material.dart';
import 'package:insta_clone/Widgets/uihelper.dart';

import '../BotoomNaV/Bottom_Nav.dart';
import '../Home/Home_Screnn.dart';
import '../SignUp/SignUp_Screen.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              UiHelper.CustomImage(imgurl: 'Logo.png'),
              const SizedBox(height: 30),

              UiHelper.customTextField(
                controller: emailController,
                text: "Email",
                toHide: false,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 15),

              UiHelper.customTextField(
                controller: passwordController,
                text: "Password",
                toHide: true,
                keyboardType: TextInputType.text,
              ),
              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: UiHelper.customTextButton(
                      text: 'Forget Password?',
                      callback: () {
                        // Navigate to forgot password screen
                      },
                    ),
                  )
                ],
              ),
              const SizedBox(height: 10),

              UiHelper.CustomButton(
                callback: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => BottomNav()),
                  );
                },
                buttonname: 'Login',
              ),
              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.facebook, color: Colors.blue, size: 28),
                  const SizedBox(width: 8),
                  UiHelper.customTextButton(
                    text: 'Login with Facebook',
                    callback: () {},
                  ),
                ],
              ),
              const SizedBox(height: 15),

              Text(
                "OR",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 15),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an Account?",
                    style: TextStyle(fontSize: 14, color: Colors.white),
                  ),
                  UiHelper.customTextButton(
                    text: 'SignUp',
                    callback: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => SignupScreen()),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}