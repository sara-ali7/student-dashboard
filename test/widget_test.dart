import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:student_dashboard/dashboard_data.dart';
import 'package:student_dashboard/main.dart';

void main() {
  test('Beginner Dart helper functions return expected values', () {
    expect(getGreeting(8), 'Good Morning');
    expect(getGreeting(14), 'Good Afternoon');
    expect(getGreeting(20), 'Good Evening');

    expect(getInitials('Hana Tesfaye'), 'HT');
    expect(getInitials('Abebe'), 'A');

    expect(countPendingActivities(initialActivities), 3);
    expect(calculateGpa(initialCourses), closeTo(3.75, 0.001));
  });

  testWidgets('Student dashboard renders and updates state on tap', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const StudentDashboardApp());

    expect(find.text(getGreeting(DateTime.now().hour)), findsOneWidget);
    expect(find.text('Saron Kebede'), findsOneWidget);
    expect(find.text('Quick Actions'), findsOneWidget);
    expect(find.text('Recent Activity'), findsOneWidget);
    expect(find.text('My Courses'), findsOneWidget);

    expect(find.text('3'), findsOneWidget);
    await tester.ensureVisible(find.text('Submit Mobile Dev Assignment 3'));
    await tester.tap(find.text('Submit Mobile Dev Assignment 3'));
    await tester.pump();
    expect(find.text('2'), findsOneWidget);

    // Tapping a course card advances its week from Week 5 to Week 6.
    await tester.ensureVisible(find.text('Mobile App Development'));
    await tester.tap(find.text('Mobile App Development'));
    await tester.pump();
    expect(find.text('Week 6 of 12'), findsOneWidget);

    await tester.ensureVisible(find.text('Schedule'));
    await tester.tap(find.text('Schedule'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.text('Close'), findsOneWidget);
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Add'));
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();
    expect(find.text('Add Activity'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Add'));
    await tester.pump();
    expect(find.text('Please enter an activity title'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Study for Quiz');
    await tester.tap(find.widgetWithText(FilledButton, 'Add'));
    await tester.pumpAndSettle();
    expect(find.text('Study for Quiz'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
  });
}
