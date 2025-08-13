import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'app_colors.dart';

class MorningDhikrScreen extends StatefulWidget {
  const MorningDhikrScreen({super.key});

  @override
  State<MorningDhikrScreen> createState() => _MorningDhikrScreenState();

}

class _MorningDhikrScreenState extends State<MorningDhikrScreen> {
  @override
  int  currentIndex=0;
  bool IsMorning = true;
  Color selectColor =  Colors.greenAccent;
  int currentCounter = 1;

  List<Map<String, dynamic>> morningAzkar = [
    {
      'text': 'اللّهُ لا إِلـهَ إِلاّ هُوَ الْحَيُّ الْقَيّومُ... (آية الكرسي - البقرة: 255)',
      'repeat': 1,
    },
    {
      'text': 'قُلْ هُوَ اللَّهُ أَحَدٌ...\nقُلْ أَعُوذُ بِرَبِّ الْفَلَقِ...\nقُلْ أَعُوذُ بِرَبِّ النَّاسِ... (3 مرات)',
      'repeat': 3,
    },
    {
      'text': 'أصبحنا وأصبح الملك لله والحمد لله، لا إله إلا الله وحده لا شريك له، له الملك وله الحمد وهو على كل شيء قدير...',
      'repeat': 1,
    },
    {
      'text': 'اللهم بك أصبحنا وبك أمسينا، وبك نحيا وبك نموت وإليك النشور.',
      'repeat': 1,
    },
    {
      'text': 'اللهم إني أسألك علماً نافعاً، ورزقاً طيباً، وعملاً متقبلاً.',
      'repeat': 1,
    },
    {
      'text': 'رضيت بالله رباً، وبالإسلام ديناً، وبمحمد صلى الله عليه وسلم نبياً.',
      'repeat': 1,
    },
    {
      'text': 'اللهم عافني في بدني، اللهم عافني في سمعي، اللهم عافني في بصري، لا إله إلا أنت.',
      'repeat': 3,
    },
    {
      'text': 'اللهم إني أعوذ بك من الكفر، والفقر، وأعوذ بك من عذاب القبر، لا إله إلا أنت.',
      'repeat': 3,
    },
    {
      'text': 'اللهم ما أصبح بي من نعمة أو بأحد من خلقك فمنك وحدك لا شريك لك، فلك الحمد ولك الشكر.',
      'repeat': 1,
    },
    {
      'text': 'أصبحنا على فطرة الإسلام، وعلى كلمة الإخلاص، وعلى دين نبينا محمد ﷺ، وعلى ملة أبينا إبراهيم، حنيفاً مسلماً وما كان من المشركين.',
      'repeat': 1,
    },
  ];


  List<Map<String, dynamic>> eveningAzkar = [
    {
      'text': 'اللّهُ لا إِلـهَ إِلاّ هُوَ الْحَيُّ الْقَيّومُ... (آية الكرسي - البقرة: 255)',
      'repeat': 1,
    },
    {
      'text': 'قُلْ هُوَ اللَّهُ أَحَدٌ...\nقُلْ أَعُوذُ بِرَبِّ الْفَلَقِ...\nقُلْ أَعُوذُ بِرَبِّ النَّاسِ... (3 مرات)',
      'repeat': 3,
    },
    {
      'text': 'أمسينا وأمسى الملك لله، والحمد لله، لا إله إلا الله وحده لا شريك له، له الملك وله الحمد وهو على كل شيء قدير...',
      'repeat': 1,
    },
    {
      'text': 'اللهم بك أمسينا وبك أصبحنا، وبك نحيا وبك نموت، وإليك المصير.',
      'repeat': 1,
    },
    {
      'text': 'اللهم إني أسألك خير هذه الليلة، فتحها، ونصرها، ونورها، وبركتها، وهداها، وأعوذ بك من شر ما فيها وشر ما بعدها.',
      'repeat': 1,
    },
    {
      'text': 'رضيت بالله رباً، وبالإسلام ديناً، وبمحمد صلى الله عليه وسلم نبياً.',
      'repeat': 3,
    },
    {
      'text': 'اللهم إني أمسيت أشهدك، وأشهد حملة عرشك، وملائكتك وجميع خلقك، أنك أنت الله لا إله إلا أنت، وحدك لا شريك لك، وأن محمداً عبدك ورسولك.',
      'repeat': 4,
    },
    {
      'text': 'اللهم إني أعوذ بك من الهم والحزن، والعجز والكسل، والبخل والجبن، وضلع الدين وغلبة الرجال.',
      'repeat': 1,
    },
    {
      'text': 'اللهم ما أمسى بي من نعمة أو بأحد من خلقك فمنك وحدك لا شريك لك، فلك الحمد ولك الشكر.',
      'repeat': 1,
    },
    {
      'text': 'أمسينا على فطرة الإسلام، وعلى كلمة الإخلاص، وعلى دين نبينا محمد ﷺ، وعلى ملة أبينا إبراهيم، حنيفاً مسلماً وما كان من المشركين.',
      'repeat': 1,
    },
  ];


  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.primary,
          centerTitle: true,
          title: Text('أذكار الصباح و المساء',style: TextStyle(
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
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: (){
                    setState(() {
                      IsMorning = true;
                       currentIndex=0;
                    });
                    },
                    child: Container(
                      height: 50,
                      width: 140,

                      decoration:BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(25),
                        border:Border.all(
                            color: IsMorning? Colors.greenAccent : AppColors.primary,
                          width: 3
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                            Icon(FontAwesomeIcons.sun,color: AppColors.text2,),
                          SizedBox(
                            width: 10,
                          ),
                          Text('اذكار الصباح',style: TextStyle(
                            color: AppColors.text2,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,

                          ),)
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 24,
                  ),
                  GestureDetector(
                    onTap: (){
                      setState(() {
                        IsMorning = false;
                         currentIndex=0;
                      });
                    },
                    child: Container(
                      height: 50,
                      width: 140,

                      decoration:BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(25),
                        border:Border.all(

                            color: IsMorning?AppColors.primary: Colors.greenAccent,
                            width: 3
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(FontAwesomeIcons.moon,color: AppColors.text2,),
                          SizedBox(
                            width: 10,
                          ),
                          Text('اذكار المساء',style: TextStyle(
                            color: AppColors.text2,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,

                          ),)
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(
                height: 170,
                width: 300,
                child: Center(
                  child: Text(IsMorning?morningAzkar[ currentIndex]['text']as String:eveningAzkar[ currentIndex]['text']as String,
                    textAlign: TextAlign.center
                    ,style: TextStyle(
                    fontSize: 20,

                  ),),
                ),
              ),

              ElevatedButton(onPressed: (){
                setState(() {
                  if(IsMorning==true){

    if( currentCounter < morningAzkar[currentIndex]['repeat']-1 ){
    currentCounter++;
    }
    else{
    currentCounter=0;
    if(currentIndex<morningAzkar.length-1){
    currentIndex++;}
    else {
      currentIndex=morningAzkar.length-1;

    }

    }

    }
      else{
                    if( currentCounter < eveningAzkar[currentIndex]['repeat']-1 ){
                      currentCounter++;
                    }
                    else{
                      currentCounter=0;
                      if(currentIndex<eveningAzkar.length-1){
                        currentIndex++;}
                      else {
                        currentIndex=eveningAzkar.length-1;

                      }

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
              Text('${currentIndex+1}/10'),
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
                  ElevatedButton(onPressed: (){},
                      style: ElevatedButton.styleFrom(
                          shape: CircleBorder(),
                          backgroundColor:currentIndex>=8? Color(0xFFA2DED0):AppColors.secondary,
                          padding: EdgeInsets.all(10)
                      ),
                      child: Text('9',style: TextStyle(
                        color: AppColors.text2,
                        fontSize: 20,
                      ),)),
                  ElevatedButton(onPressed: (){},
                      style: ElevatedButton.styleFrom(
                          shape: CircleBorder(),
                          backgroundColor:currentIndex>=9? Color(0xFFA2DED0):AppColors.secondary,
                          padding: EdgeInsets.all(10)
                      ),
                      child: Text('10',style: TextStyle(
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
