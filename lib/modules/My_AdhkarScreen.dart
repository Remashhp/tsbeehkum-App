import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tsbeehkum/modules/homeLayout.dart';

import 'adhkar_details.dart';
import 'app_colors.dart';

class MyAdhkarscreen extends StatefulWidget {
  const MyAdhkarscreen({super.key});

  @override
  State<MyAdhkarscreen> createState() => _MyAdhkarscreenState();
}

class _MyAdhkarscreenState extends State<MyAdhkarscreen> {
  @override
  String section = 'الافتراضي'; // القيمة الافتراضية

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        centerTitle: true,
        title: Text('الاقسام',style: TextStyle(
          color: AppColors.text2,
          fontWeight: FontWeight.bold,
        ),),
      ),
      backgroundColor: AppColors.background,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(

          children: [

            Text('الاقسام',textAlign:TextAlign.start,style:  TextStyle(

              fontSize: 24,
            ), ),
            SizedBox(

              height: 24,
            ),

           GestureDetector(
             onTap: (){
               String section = 'الادعية الخاصة'; // القيمة الافتراضية
               Navigator.push(context, MaterialPageRoute(builder:
               (context)=> adhkar_details(section: section)
               ));

             },
             child: Container(
               height: 50,
                 decoration:BoxDecoration(

                   borderRadius: BorderRadius.circular(30),
                   color: AppColors.primary,

                 ),

               child: Row(
                 children: [
                   SizedBox(width: 15),
                   SvgPicture.asset(
                       'assets/icons/Praying.svg', height: 30,width: 30,
                   ),
                   SizedBox(width: 15),
                   Text('الادعية الخاصة',style: TextStyle(
                     color: AppColors.text2,
                     fontSize: 20
                   ),)
                 ],

               ),




             ),
           ),
            SizedBox(height: 16), // المسافة العمودية

            GestureDetector(
              onTap: (){
                String section = 'الاذكار الخاصة'; // القيمة الافتراضية
                Navigator.push(context, MaterialPageRoute(builder:
                    (context)=> adhkar_details(section: section)
                ));

              },
              child: Container(
                height: 50,
                decoration:BoxDecoration(

                  borderRadius: BorderRadius.circular(30),
                  color: AppColors.primary,

                ),

                child: Row(
                  children: [
                    SizedBox(width: 15),
                    SvgPicture.asset(
                        'assets/icons/bead.svg'
                            ,width: 40,height: 40
                        ,
                    ),
                    SizedBox(width: 15),
                    Text('الاذكار الخاصة',style: TextStyle(
                        color: AppColors.text2,
                        fontSize: 20
                    ),)
                  ],

                ),



              ),
            ),
            SizedBox(height: 16), // المسافة العموديةو

            GestureDetector(
              onTap: (){
                String section = 'الاحاديث الخاصة'; // القيمة الافتراضية
                Navigator.push(context, MaterialPageRoute(builder:
                    (context)=> adhkar_details(section: section)
                ));

              },
              child: Container(
                height: 50,
                decoration:BoxDecoration(

                  borderRadius: BorderRadius.circular(30),
                  color: AppColors.primary,

                ),

                child: Row(
                  children: [
                    SizedBox(width: 15),
                    SvgPicture.asset(
                        'assets/icons/LearningAlQuran.svg',width: 30,
                        height: 30,
                    ),
                    SizedBox(width: 15),
                    Text(
                      'الاحاديث الخاصة'
                   ,style: TextStyle(
                        color: AppColors.text2,
                        fontSize: 20
                    ),)
                  ],

                ),



              ),
            ),
            SizedBox(height: 16), // المسافة العمودية
          ],


        ),
      ),

    );
  }
}
