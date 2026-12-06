import 'package:material_ui/material_ui.dart';

// ---------- Models ----------
class Activity {
  final IconData icon;
  final String title;
  final String time;

  const Activity(this.icon, this.title, this.time);
}

class Course {
  final String title;
  final String instructor;
  final int week;
  final int totalWeeks;
  final Color color;

  const Course(
    this.title,
    this.instructor,
    this.week,
    this.totalWeeks,
    this.color,
  );
}

// ---------- Hardcoded lists ----------
const List<Activity> activities = [
  Activity(
    Icons.upload_file,
    'Submitted Mobile Dev Assignment 3',
    '2 hours ago',
  ),
  Activity(Icons.grade, 'New Grade Published', 'Yesterday'),
  Activity(Icons.campaign, 'New Announcement Available', '2 days ago'),
  Activity(Icons.message, 'Message Received', '3 days ago'),
  Activity(Icons.event_available, 'Attendance Marked: Databases', '4 days ago'),
];

const List<Course> courses = [
  Course('Mobile App Development', 'Mr. Abebe', 5, 12, Color(0xFF3F51B5)),
  Course('Database Systems', 'Dr. Selam', 8, 12, Color(0xFF009688)),
  Course('Software Engineering', 'Ms. Hanna', 3, 12, Color(0xFFFF7043)),
  Course('Computer Networks', 'Mr. Dawit', 10, 12, Color(0xFF8E24AA)),
];
