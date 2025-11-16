import 'package:flutter/material.dart';

class UiHelper {
  // 🔹 Custom Text Button
  static Widget customTextButton({
    required String text,
    required VoidCallback callback,
  }) {
    return TextButton(
      onPressed: callback,
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.blueAccent,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // 🔹 Custom TextField
  static Widget customTextField({
    required TextEditingController controller,
    required String text,
    required bool toHide,
    required TextInputType keyboardType,  // ❗ REQUIRED NOW
  }) {
    return Container(
      height: 44,
      width: 343,
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(7),
      ),
      child: TextField(
        controller: controller,
        obscureText: toHide,
        keyboardType: keyboardType,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: text,
          hintStyle: const TextStyle(
            fontSize: 14,
            color: Colors.white70,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 12),
        ),
      ),
    );
  }


  // 🔹 Custom Image
  static Widget CustomImage({required String imgurl}) {
    return Image.asset(
      'assets/images/$imgurl',
      fit: BoxFit.cover, // optional
    );
  }
  static Widget CustomButton({
    required VoidCallback callback,
    required String buttonname,
  }) {
    return SizedBox(
      height: 40,
      width: 343,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF3797EF),shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(5),
        )
        ),
        onPressed: callback, // ← Ye chalata hai upar wala function
        child: Text(buttonname,style: TextStyle(fontSize: 14,color: Colors.white),),
      ),
    );
  }

}
