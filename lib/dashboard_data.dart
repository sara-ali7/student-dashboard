import 'package:material_ui/material_ui.dart';

class Activity {
  final IconData icon;
  final String title;
  final String time;
  final bool isDone;

  const Activity(this.icon, this.title, this.time, {this.isDone = false});
  Activity copyWith({bool? isDone}) {
    return Activity(icon, title, time, isDone: isDone ?? this.isDone);
  }
}

class Course {
  final String title;
  final String instructor;
  final int week;
  final int totalWeeks;
  final Color color;
  final double grade;

  const Course(
    this.title,
    this.instructor,
    this.week,
    this.totalWeeks,
    this.color, {
    this.grade = 3.7,
  });

  double get progress => totalWeeks == 0 ? 0 : week / totalWeeks;
  int get percent => (progress * 100).round();
  bool get isCompleted => week >= totalWeeks;

  Course copyWith({int? week}) {
    return Course(
      title,
      instructor,
      week ?? this.week,
      totalWeeks,
      color,
      grade: grade,
    );
  }
}

String getGreeting(int hour) {
  if (hour < 12) {
    return 'Good Morning';
  } else if (hour < 17) {
    return 'Good Afternoon';
  } else {
    return 'Good Evening';
  }
}

String getInitials(String fullName) {
  final parts = fullName.trim().split(RegExp(r'\s+'));
  String initials = '';
  for (final part in parts) {
    if (part.isNotEmpty) {
      initials += part[0].toUpperCase();
    }
    if (initials.length == 2) break;
  }
  return initials.isEmpty ? '?' : initials;
}

int countPendingActivities(List<Activity> list) {
  int count = 0;
  for (final item in list) {
    if (!item.isDone) {
      count++;
    }
  }
  return count;
}

double calculateGpa(List<Course> list) {
  if (list.isEmpty) return 0.0;
  double total = 0;
  for (final course in list) {
    total += course.grade;
  }
  return total / list.length;
}

int averageCourseProgress(List<Course> list) {
  if (list.isEmpty) return 0;
  int totalPercent = 0;
  for (final course in list) {
    totalPercent += course.percent;
  }
  return (totalPercent / list.length).round();
}

const List<Activity> initialActivities = [
  Activity(Icons.upload_file, 'Submit Mobile Dev Assignment 3', '2 hours ago',),
  Activity(Icons.grade, 'Review New Grade Published', 'Yesterday', isDone: true),
  Activity(Icons.campaign, 'Read New Announcement', '2 days ago'),
  Activity(Icons.message, 'Reply to Advisor Message', '3 days ago'),
  Activity(Icons.event_available, 'Attendance Marked: Databases', '4 days ago', isDone: true,),
];

const List<Course> initialCourses = [
  Course('Mobile App Development', 'Mr. Abebe', 5, 12, Color(0xFF3F51B5), grade: 3.9,),
  Course('Database Systems', 'Dr. Selam', 8, 12, Color(0xFF009688), grade: 3.8,),
  Course('Software Engineering', 'Ms. Hanna', 3, 12, Color(0xFFFF7043), grade: 3.6,),
  Course('Computer Networks', 'Mr. Dawit', 10, 12, Color(0xFF8E24AA), grade: 3.7,),
];
