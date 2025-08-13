import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class adhkar_details extends StatefulWidget {
  final String section;

  const adhkar_details({super.key, required this.section});

  @override
  State<adhkar_details> createState() => _adhkar_detailsState();
}

class _adhkar_detailsState extends State<adhkar_details> {
  List<Map<String, String>> thiker = [];

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadThiker();
  }

  Future<void> loadThiker() async {
    final prefs = await SharedPreferences.getInstance();
    String? jsonString = prefs.getString('thiker_${widget.section}');
    if (jsonString == null) {
      thiker = [];
      setState(() {});
      return;
    }

    try {
      var decoded = jsonDecode(jsonString);
      if (decoded is List) {
        if (decoded.isEmpty) {
          thiker = [];
        } else {
          var first = decoded[0];
          if (first is String) {
            // بيانات قديمة: List<String> - تحويل كل String إلى Map
            List<String> stringList = List<String>.from(decoded);
            thiker = stringList.map<Map<String, String>>((e) => {
              'title': e,
              'content': ''
            }).toList();
          } else if (first is Map) {
            // بيانات صحيحة: List<Map<String, String>>
            thiker = decoded.map<Map<String, String>>((e) {
              if (e is Map) {
                return Map<String, String>.from(e);
              } else {
                return <String, String>{'title': '', 'content': ''};
              }
            }).toList();
          } else {
            thiker = [];
          }
        }
      } else {
        thiker = [];
      }
    } catch (e) {
      thiker = [];
    }
    setState(() {});
  }

  Future<void> saveThiker() async {
    final prefs = await SharedPreferences.getInstance();
    String jsonString = jsonEncode(thiker);
    await prefs.setString('thiker_${widget.section}', jsonString);
  }

  Future<void> _dialogBuilder(BuildContext context) {
    return showDialog<void>(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(
              'إضافة دعاء جديد',
              style: TextStyle(
                color: AppColors.secondary,
              ),
            ),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: _titleController,
                    decoration: InputDecoration(
                      hintText: 'العنوان',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(15),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  TextField(
                    controller: _contentController,
                    maxLines: 5,
                    minLines: 3,
                    decoration: InputDecoration(
                      hintText: 'النص',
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
            ),
            actions: [
              Center(
                child: ElevatedButton(
                  onPressed: () async {
                    if (_titleController.text.trim().isEmpty ||
                        _contentController.text.trim().isEmpty) {
                      // ممكن تضيف رسالة خطأ هنا لو حبيت
                      return;
                    }
                    setState(() {
                      thiker.add({
                        'title': _titleController.text.trim(),
                        'content': _contentController.text.trim(),
                      });
                    });
                    await saveThiker();
                    _titleController.clear();
                    _contentController.clear();
                    Navigator.pop(context);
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        centerTitle: true,
        title: Text(
          widget.section,
          style: TextStyle(
            color: AppColors.text2,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                widget.section,
                style: TextStyle(
                  color: AppColors.secondary,
                  fontSize: 20,
                ),
              ),
              SizedBox(width: 160),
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
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
              )
            ],
          ),
          SizedBox(height: 24),
          Container(
            height: 500,
            width: MediaQuery.of(context).size.width * 0.8,
            decoration:
            BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(30)),
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 0),
              itemCount: thiker.length,
              itemBuilder: (context, index) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 24),
                    Text(
                      thiker[index]['title'] ?? '',
                      style: TextStyle(
                        fontSize: 20,
                        color: AppColors.text2,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      thiker[index]['content'] ?? '',
                      style: TextStyle(color: AppColors.text2),
                    ),
                    SizedBox(height: 10),
                    Container(
                      width: MediaQuery.of(context).size.width * 0.7,
                      height: 2,
                      color: AppColors.text2,
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
