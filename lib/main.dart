import 'package:flutter/material.dart';
import 'package:flutter_app/model/exam.dart';
import 'package:flutter_app/pages/exams_page.dart';
import 'package:flutter_app/pages/exams_status.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final List<Exam> examList = [
    Exam('Web Programming', DateTime(2025, 12, 11, 10, 0), [
      'LAB2',
      'LAB3',
    ], false),
    Exam('Calculus', DateTime(2025, 6, 11, 12, 0), ['TMF315', 'MF123'], false),
    Exam('Advanced Web Design', DateTime(2025, 6, 11, 14, 0), [
      'TMF123',
    ], false),
    Exam('Advanced Programming', DateTime(2025, 12, 20, 11, 0), [
      'LAB13',
    ], false),
    Exam('Computer Networks', DateTime(2025, 8, 11, 9, 0), [
      'LAB12',
      'LAB3',
    ], false),
    Exam('Physics', DateTime(2025, 10, 11, 13, 0), ['TMF203', 'MF123'], false),
    Exam('Software Testing', DateTime(2025, 10, 11, 13, 0), ['200V'], false),
    Exam('Databases', DateTime(2025, 11, 11, 16, 0), ['LAB117'], false),
    Exam('Digitalization', DateTime(2025, 12, 11, 15, 0), ['LAB2'], false),
    Exam('Structural Programming', DateTime(2025, 12, 9, 14, 0), [
      'LAB117',
    ], false),
  ]..sort((a, b) => a.dateTime.compareTo(b.dateTime));

  int get myExamsCount => examList.where((e) => e.isMyExam).length;

  void markAsMyExam(Exam exam) {
    setState(() {
      exam.isMyExam = !exam.isMyExam;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: Text("Распоред за испити - 196015")),
        body: ListView(
          children: [
            ExamsStatus(exams: examList, myExamsCount: myExamsCount),
            Card(
              color: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(0),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 60, bottom: 30),
                    child: Text(
                      "EXAMS LIST",
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 30,
                        letterSpacing: 7,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            ExamsGridView(
              exams: examList,
              myExamsCount: myExamsCount,
              onMarkAsMyExam: markAsMyExam,
            ),
          ],
        ),
      ),
    );
  }
}
