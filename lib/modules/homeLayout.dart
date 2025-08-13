import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:tsbeehkum/modules/EveningDhikrScreen.dart';
import 'package:tsbeehkum/modules/MorningDhikrScreen.dart';
import 'package:tsbeehkum/modules/My_AdhkarScreen.dart';
import 'RuqyahScreen.dart';
import 'SettingScreen.dart';
import 'TasbeehScreen.dart';
import 'app_colors.dart';
import 'homeScreen.dart';

class homeLayout extends StatefulWidget {
  const homeLayout({super.key});



  @override
  State<homeLayout> createState() => _homeLayoutState();

}

class _homeLayoutState extends State<homeLayout> {
  int currentIndex=1;
  List<Widget>screens =
  [
    SettingScreen(),
    homeScreen(),
  ];
  
  List<String> titles =[
    'الاعدادات',
    'الرئيسية',
    
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        centerTitle: true,
        title: Text(titles[currentIndex],style: TextStyle(
          color: AppColors.text2,
          fontWeight: FontWeight.bold,
        ),),
      ),
      body: screens[currentIndex],
      backgroundColor: AppColors.background,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.text2,
        elevation: 5,
        currentIndex: currentIndex,
        onTap:(index) {
          setState(() {
            currentIndex = index;
            print(index);
          });

        },
          selectedItemColor:AppColors.primary,

        items:[
          BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: 'الاعدادات',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'الرئيسية',
          ),

        ],
        

      ),


    );
  }
}
