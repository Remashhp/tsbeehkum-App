import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'app_colors.dart';

class TasbeehScreen extends StatefulWidget {
  const TasbeehScreen({super.key});

  @override
  State<TasbeehScreen> createState() => _TasbeehScreenState();
}

class _TasbeehScreenState extends State<TasbeehScreen> {
  List<String> azkarTypes = [
    'استغفر الله',
    'سبحان الله',
    'لا اله إلا الله وحده لا شريك له',
    'لا حول ولا قوة إلا بالله',
    'لا اله إلا انت سبحانك اني كنت من الظالمين'
  ];
  int counter = 0;
  int azkarSelect = 0;

  @override
  Widget build(BuildContext context) {
    const double imageAspectRatio = 1.5; // نسبة ارتفاع الصورة إلى العرض (غيّرها حسب أبعاد صورتك)

    final screenWidth = MediaQuery.of(context).size.width;
    final double maxWidth = 300; // أقصى عرض للصورة (عدّل حسب الحاجة)

    final double containerWidth =
    screenWidth * 0.8 > maxWidth ? maxWidth : screenWidth * 0.8;
    final double containerHeight = containerWidth * imageAspectRatio;

    final double topPos = containerHeight * 0.10;
    final double rightPos = containerWidth * 0.10;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        centerTitle: true,
        title: Text(
          'المسبحة',
          style: TextStyle(
            color: AppColors.text2,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      backgroundColor: AppColors.background,
      body: Center(
        child: Container(
          width: containerWidth,
          height: containerHeight,
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  'assets/Images/mesbahaTemplate.png',
                  fit: BoxFit.fill,
                ),
              ),
              Positioned(
                top: topPos,
                right: rightPos,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () {
                            setState(() {
                              azkarSelect =
                                  (azkarSelect + 1) % azkarTypes.length;
                            });
                          },
                          icon: Icon(FontAwesomeIcons.arrowRight),
                        ),
                        SizedBox(width: 8),
                        Text(
                          'نوع الذكر',
                          style: TextStyle(fontSize: 17),
                        ),
                        SizedBox(width: 8),
                        IconButton(
                          onPressed: () {
                            setState(() {
                              azkarSelect = azkarSelect > 0
                                  ? azkarSelect - 1
                                  : azkarTypes.length - 1;
                            });
                          },
                          icon: Icon(FontAwesomeIcons.arrowLeft),
                        ),
                      ],
                    ),
                    SizedBox(
                      width: 250,
                      child: Text(
                        azkarTypes[azkarSelect],
                        style: TextStyle(
                            fontSize: 20, color: AppColors.secondary),
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          counter = 0;
                        });
                      },
                      child: Text(
                        'إعادة الضبط',
                        style: TextStyle(color: AppColors.secondary),
                      ),
                    ),
                    Container(
                      color: AppColors.text2,
                      width: 130,
                      alignment: Alignment.center,
                      child: Text(
                        '$counter',
                        style: TextStyle(fontSize: 25),
                      ),
                    ),
                    SizedBox(height: 17),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          counter++;
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        shape: CircleBorder(),
                        backgroundColor: AppColors.primary,
                        padding: EdgeInsets.all(60),
                      ),
                      child: Text(''),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
