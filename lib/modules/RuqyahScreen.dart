import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'app_colors.dart';



class RuqyahScreen extends StatefulWidget {
  const RuqyahScreen({super.key});

  @override
  State<RuqyahScreen> createState() => _RuqyahScreenState();
}

class _RuqyahScreenState extends State<RuqyahScreen> {
  @override
  int  currentIndex=0;
  int currentCounter = 1;


  List<Map<String, dynamic>> ruqyahList = [
    {
      'text': '﷽\nالحمدُ للهِ ربِّ العالمينَ، الرَّحمنِ الرَّحيمِ، مالكِ يومِ الدِّينِ... (الفاتحة)',
      'repeat': 1,
    },
    {
      'text': 'اللَّهُ لا إِلَٰهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ... (آية الكرسي - البقرة: 255)',
      'repeat': 1,
    },
    {
      'text': 'وَأُوحِيَ إِلَيَّ هَٰذَا الْقُرْآنُ لِأُنذِرَكُم بِهِ وَمَن بَلَغَ...',
      'repeat': 1,
    },
    {
      'text': 'وَنُنَزِّلُ مِنَ الْقُرْآنِ مَا هُوَ شِفَاءٌ وَرَحْمَةٌ لِّلْمُؤْمِنِينَ...',
      'repeat': 1,
    },
    {
      'text': 'قُلْ هُوَ اللَّهُ أَحَدٌ...\nقُلْ أَعُوذُ بِرَبِّ الْفَلَقِ...\nقُلْ أَعُوذُ بِرَبِّ النَّاسِ...',
      'repeat': 3,
    },
    {
      'text': 'بِسْمِ اللهِ أَرْقِيكَ، مِنْ كُلِّ شَيْءٍ يُؤْذِيكَ، مِنْ شَرِّ كُلِّ نَفْسٍ أَوْ عَيْنٍ حَاسِدٍ، اللَّهُ يَشْفِيكَ...',
      'repeat': 3,
    },
    {
      'text': 'اللَّهُمَّ رَبَّ النَّاسِ، أَذْهِبِ الْبَأْسَ، اشْفِ أَنْتَ الشَّافِي، لَا شِفَاءَ إِلَّا شِفَاؤُكَ...',
      'repeat': 3,
    },
    {
      'text': 'أَعُوذُ بِكَلِمَاتِ اللَّهِ التَّامَّاتِ مِنْ شَرِّ مَا خَلَقَ.',
      'repeat': 3,
    },
  ];




  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        centerTitle: true,
        title: Text('الرقية الشرعية',style: TextStyle(
          color: AppColors.text2,
          fontWeight: FontWeight.bold,
        ),),
      ),
      backgroundColor: AppColors.background,
      body:Center(
        child: Column(
          children: [
            SizedBox(
              height: 48,
            ),

            Text('ينفث على ماء او يقرأ على المريض',style: TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
              fontSize: 15,

            ),),

            SizedBox(
              height: 170,
              width: 300,
              child: Center(
                child: Text(ruqyahList[ currentIndex]['text']as String,
                  textAlign: TextAlign.center
                  ,style: TextStyle(
                    fontSize: 20,

                  ),),
              ),
            ),

            ElevatedButton(onPressed: (){
              setState(() {


                  if( currentCounter < ruqyahList[currentIndex]['repeat']-1 ){
                    currentCounter++;
                  }
                  else{
                    currentCounter=0;
                    if(currentIndex<ruqyahList.length-1){
                      currentIndex++;}
                    else {
                      currentIndex=ruqyahList.length-1;

                    }



                }

              }
              );

            }

                ,
                style: ElevatedButton.styleFrom(
                    shape: CircleBorder(),
                    backgroundColor: AppColors.primary,
                    padding: EdgeInsets.all(40)
                ),
                child: Text('$currentCounter',style: TextStyle(
                  color: AppColors.text2,
                  fontSize: 40,
                ),)),
            SizedBox(
              height: 15,
            ),
            Text('${currentIndex+1}/8'),
            SizedBox(
              height: 15,
            ),


            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                ElevatedButton(onPressed: (){},
                    style: ElevatedButton.styleFrom(
                        shape: CircleBorder(),
                        backgroundColor:Color(0xFFA2DED0)
                        ,
                        padding: EdgeInsets.all(10)
                    ),
                    child: Text('1',style: TextStyle(
                      color: AppColors.text2,
                      fontSize: 20,
                    ),)),
                ElevatedButton(onPressed: (){},
                    style: ElevatedButton.styleFrom(
                        shape: CircleBorder(),
                        backgroundColor:currentIndex>=1? Color(0xFFA2DED0):AppColors.secondary,

                        padding: EdgeInsets.all(10)
                    ),
                    child: Text('2',style: TextStyle(
                      color: AppColors.text2,
                      fontSize: 20,
                    ),)),
                ElevatedButton(onPressed: (){},
                    style: ElevatedButton.styleFrom(
                        shape: CircleBorder(),
                        backgroundColor:currentIndex>=2? Color(0xFFA2DED0):AppColors.secondary,

                        padding: EdgeInsets.all(10)
                    ),
                    child: Text('3',style: TextStyle(
                      color: AppColors.text2,
                      fontSize: 20,
                    ),)),
                ElevatedButton(onPressed: (){},
                    style: ElevatedButton.styleFrom(
                        shape: CircleBorder(),
                        backgroundColor:currentIndex>=3? Color(0xFFA2DED0):AppColors.secondary,

                        padding: EdgeInsets.all(10)
                    ),
                    child: Text('4',style: TextStyle(
                      color: AppColors.text2,
                      fontSize: 20,
                    ),)),
                ElevatedButton(onPressed: (){},
                    style: ElevatedButton.styleFrom(
                        shape: CircleBorder(),
                        backgroundColor:currentIndex>=4? Color(0xFFA2DED0):AppColors.secondary
                        ,
                        padding: EdgeInsets.all(10)
                    ),
                    child: Text('5',style: TextStyle(
                      color: AppColors.text2,
                      fontSize: 20,
                    ),)),

              ],
            ),
            SizedBox(
              height: 15,
            ),



            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                ElevatedButton(onPressed: (){},
                    style: ElevatedButton.styleFrom(
                        shape: CircleBorder(),
                        backgroundColor:currentIndex>=5? Color(0xFFA2DED0):AppColors.secondary,
                        padding: EdgeInsets.all(10)
                    ),
                    child: Text('6',style: TextStyle(
                      color: AppColors.text2,
                      fontSize: 20,
                    ),)),
                ElevatedButton(onPressed: (){},
                    style: ElevatedButton.styleFrom(
                        shape: CircleBorder(),
                        backgroundColor:currentIndex>=6? Color(0xFFA2DED0):AppColors.secondary,
                        padding: EdgeInsets.all(10)
                    ),
                    child: Text('7',style: TextStyle(
                      color: AppColors.text2,
                      fontSize: 20,
                    ),)),
                ElevatedButton(onPressed: (){},
                    style: ElevatedButton.styleFrom(
                        shape: CircleBorder(),
                        backgroundColor:currentIndex>=7? Color(0xFFA2DED0):AppColors.secondary,
                        padding: EdgeInsets.all(10)
                    ),
                    child: Text('8',style: TextStyle(
                      color: AppColors.text2,
                      fontSize: 20,
                    ),)),


              ],
            )
          ],
        ),
      ),
    );
  }
}
