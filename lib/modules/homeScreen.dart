import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'MorningDhikrScreen.dart';
import 'My_AdhkarScreen.dart';
import 'RuqyahScreen.dart';
import 'TasbeehScreen.dart';
import 'app_colors.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class homeScreen extends StatefulWidget {
  const homeScreen({super.key});

  @override
  State<homeScreen> createState() => _homeScreenState();
}

class _homeScreenState extends State<homeScreen> {
  @override

  void initState() {
    super.initState();
    loadTasks(); // نحمل المهام المخزنة
  }

  final TextEditingController _newTask =
      TextEditingController(); //- تشير للمتغيرات البرايفت
  List<String> tasks = [];
  List<bool> isDoneList = [];

  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Image.asset(
              'assets/Images/start_content_img.png',
              width: double.infinity,
              height: 230, // أو أي ارتفاع تبغاه
              fit: BoxFit.cover,
            ),
            Text(
              'واذكر ربك كثيرًا وسبّح بالعشي والإبكار',
              style: TextStyle(
                color: AppColors.text2,
                fontWeight: FontWeight.bold,
                fontSize: 25,
              ),
            ),
          ],
        ),
        SizedBox(
          height: 20,
        ),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'الأهداف الدينية اليومية',
                style: TextStyle(
                  color: AppColors.secondary,
                  fontSize: 20,
                ),
              ),
              SizedBox(
                width: 95,
              ),
              ElevatedButton.icon(
                onPressed: () => _dialogBuilder(context),
                label: Text(
                  'إضافة',
                  style: TextStyle(
                    color: AppColors.text2,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                icon: Icon(
                  Icons.add_circle,
                  color: AppColors.text2,
                  size: 30,
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30)),
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
              )
            ],
          ),
        ),
        SizedBox(
          height: 10,
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 0),
            children: List.generate(tasks.length, (index) {
              return Container(
                margin: EdgeInsets.symmetric(vertical: 8),
                padding: const EdgeInsets.only(right: 15),
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.text2,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x40000000),
                      offset: Offset(0, 4),
                      spreadRadius: 0,
                      blurRadius: 10,
                    )
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    IconButton(
                      onPressed: () {
                        setState(() {
                          isDoneList[index] = !isDoneList[index]; // قلب الحالة
                          saveTasks(); // نحفظ التعديل
                        });
                      },
                      icon: Icon(
                        isDoneList[index]
                            ? FontAwesomeIcons.circleCheck
                            : FontAwesomeIcons.circle,
                        color: isDoneList[index] ? Colors.green : Colors.grey,
                      ),
                    ),
                    SizedBox(width: 10),
                    Text(
                      tasks[index],
                      style: TextStyle(
                        fontSize: 20,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
        Expanded(
          child: Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap:(){
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => MyAdhkarscreen()),
                    );
                  }

                    ,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset(
                        'assets/Images/Option.png',
                        width: 196,
                        height: 170,
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            FontAwesomeIcons.heart,
                            color: AppColors.text2,
                          ),
                          Text(
                            'اذكاري الخاصة',
                            style: TextStyle(
                              color: AppColors.text2,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),

              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => TasbeehScreen()),
                    );
                  },
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset(
                        'assets/Images/Option.png',
                        width: 196,
                        height: 170,
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            'assets/icons/bead.svg',

                          ),
                          Text(
                            'المسبحة',
                            style: TextStyle(
                              color: AppColors.text2,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap:(){

                    Navigator.push(context,
                      MaterialPageRoute(builder: ((context) => RuqyahScreen() ),),
                    );

                  }

                ,

                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset(
                        'assets/Images/Option.png',
                        width: 196,
                        height: 170,
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.local_drink,
                            color: AppColors.text2,
                          ),
                          Text(
                            'الرقية الشرعية',
                            style: TextStyle(
                              color: AppColors.text2,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: (){
                Navigator.push(context,
                  MaterialPageRoute(builder: ((context) => MorningDhikrScreen() ),),
                );

                  },
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset(
                        'assets/Images/Option.png',
                        width: 196,
                        height: 170,
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            FontAwesomeIcons.solidSun,
                            color: AppColors.text2,
                          ),
                          Text(
                            'اذكار الصباح والمساء',
                            style: TextStyle(
                              color: AppColors.text2,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        )
      ],
    );
  }

// دالة إظهار الدايلوق تبع إضافة مهمة جديدة
  Future<void> _dialogBuilder(BuildContext context) {
    return showDialog<void>(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text(
              'إضافة مهمة جديدة',
              style: TextStyle(
                color: AppColors.secondary,
              ),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: _newTask,
                  decoration: InputDecoration(
                    hintText: 'قم باضافة مهمة جديدة',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(
                        Radius.circular(15),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 15),
              ],
            ),


            actions: [
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    if (_newTask.text.trim().isNotEmpty) {
                      setState(() {
                        //يحدث الواجهة بعد تعديل البيانات
                        tasks.add(_newTask.text.trim());
                        _newTask.clear(); //فنكشن تهدف الى مسح الحقل
                        isDoneList.add(false);
                      });
                      saveTasks(); // نخزن بعد الإضافة
                      Navigator.pop(
                          context); // نغلق الدايلوق (اختياري حسب السياق)
                      //context هو المفتاح اللي يستخدمه Flutter عشان يعرف وين انت حالياً في الشجرة (widget tree).
                      //
                      // Navigator.pop(context) يقول: "رجعني خطوة للخلف"، يعني اغلق الشاشة أو الـ Dialog الحالي.
                    }
                  },


                  child: Text(
                    'إضافة',
                    style: TextStyle(
                      color: AppColors.text2,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                  ),
                ),
              ),
            ],
          );
        });
  }

  // حفظ المهام في SharedPreferences
  Future<void> saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setStringList('tasks', tasks); // نخزن القائمة
    prefs.setStringList(
        'isDoneList', isDoneList.map((e) => e.toString()).toList()); // نحول bool إلى String
  }

// تحميل المهام عند فتح التطبيق
  Future<void> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      tasks = prefs.getStringList('tasks') ?? [];
      isDoneList = (prefs.getStringList('isDoneList') ?? [])
          .map((e) => e == 'true')
          .toList();
    });
  }


}
