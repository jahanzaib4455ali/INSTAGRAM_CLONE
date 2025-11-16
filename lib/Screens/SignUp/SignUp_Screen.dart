import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:insta_clone/Widgets/uihelper.dart';

import '../Login/Login_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  TextEditingController emailController =TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController usernameController =TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            UiHelper.CustomImage(imgurl: 'Logo.png'),
            SizedBox(height: 30),
            UiHelper.customTextField(controller: emailController, text: 'Email', toHide: false, keyboardType: TextInputType.emailAddress,),
          SizedBox(height: 10),
          UiHelper.customTextField(controller: passwordController, text: 'Password', toHide: true, keyboardType: TextInputType.text),
            SizedBox(height: 10),
        UiHelper.customTextField(controller: usernameController, text: 'User', toHide: false, keyboardType: TextInputType.name),
            SizedBox(height: 30),
 UiHelper.CustomButton(callback: (){}, buttonname: 'SignUp'),
            SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text("Already have an Account",style: TextStyle(color: Colors.grey,fontSize: 14),),
              UiHelper.customTextButton(text: 'Signin', callback: (){
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                );

              })
            ],
          )


          ],
        ),
      ),
    );
  }
}
