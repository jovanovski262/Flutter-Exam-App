// ignore_for_file: file_names

class Exam {
  String subject;
  DateTime dateTime;
  List<String> classrooms;
  bool isMyExam;
  Exam(this.subject, this.dateTime, this.classrooms, this.isMyExam);
  String getTime() {
    String hour = dateTime.hour.toString().padLeft(2, '0');
    String minute = dateTime.minute.toString().padLeft(2, '0');
    return "$hour:$minute";
  }

  String getDate() {
    return "${dateTime.day}.${dateTime.month}.${dateTime.year}";
  }

  String getClassrooms() {
    return classrooms.join(', ');
  }

  int getRemainingDays() {
    DateTime now = DateTime.now();
    return dateTime.difference(now).inDays;
  }

  int getRemainingHours() {
    DateTime now = DateTime.now();
    return dateTime.difference(now).inHours % 24;
  }
}
