import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'homeLayout.dart';

class spalshScreen extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: GestureDetector(
        onTap: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const homeLayout()),
          );
        },
        child: Center(
          child: Container(
            child: Image.asset("assets/Images/tasbehkm_logo.png"),
          ),
        ),
      ),
    );
  }
}
