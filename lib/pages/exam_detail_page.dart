import 'package:flutter/material.dart';
import 'package:flutter_app/model/exam.dart';

class ExamDetailPage extends StatelessWidget {
  final Exam exam;
  final void Function(Exam) onMarkAsMyExam;
  const ExamDetailPage({
    super.key,
    required this.exam,
    required this.onMarkAsMyExam,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(exam.subject),
        backgroundColor: Colors.blue[300],
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Card(
              color: Colors.yellow[300],
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Time: ${exam.getTime()}",
                      style: TextStyle(fontSize: 20),
                    ),
                  ],
                ),
              ),
            ),
            Card(
              color: Colors.yellow[300],
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Date: ${exam.getDate()}",
                      style: TextStyle(fontSize: 20),
                    ),
                  ],
                ),
              ),
            ),
            Card(
              color: Colors.yellow[300],
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Classrooms: ${exam.getClassrooms()}",
                      style: TextStyle(fontSize: 20),
                    ),
                  ],
                ),
              ),
            ),
            Card(
              color: Colors.yellow[300],
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child:
                          (exam.getRemainingDays() < 0 ||
                              exam.getRemainingHours() < 0)
                          ? Text(
                              "This exam already finished before ${exam.getRemainingDays() * -1} days, ${exam.getRemainingHours()} hours.",
                              style: TextStyle(fontSize: 20, color: Colors.red),
                              textAlign: TextAlign.center,
                              softWrap: true,
                            )
                          : Text(
                              "Remaining: ${exam.getRemainingDays()} days, ${exam.getRemainingHours()} hours.",

                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.black,
                              ),
                              textAlign: TextAlign.center,
                            ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 25),
              child: ElevatedButton(
                onPressed: () {
                  onMarkAsMyExam(exam);
                },
                child: (!exam.isMyExam)
                    ? Text("Add as MyExam")
                    : Text("Remove as MyExam"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
