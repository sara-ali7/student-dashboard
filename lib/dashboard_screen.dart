import 'package:material_ui/material_ui.dart';

import '../dashboard_data.dart';
import '../widgets/header.dart';
import '../widgets/stat.dart';
import '../widgets/action.dart';
import '../widgets/item.dart';
import '../widgets/course.dart';

/// One screen, one main vertical scroll, five sections in order:
/// Header -> Statistics -> Quick Actions -> Recent Activity -> My Courses
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  // Small helper for the section headings
  Widget _title(BuildContext context, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        text,
        style: Theme.of(context).textTheme.titleLarge
            ?.copyWith(fontWeight: FontWeight.bold),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Header
              const Header(),
              const SizedBox(height: 20),

              // 2. Statistics Row
              const Row(
                children: [
                  Expanded(
                    child: StatCard(
                      icon: Icons.menu_book,
                      value: '6',
                      label: 'Courses',
                      color: Colors.indigo,
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: StatCard(
                      icon: Icons.assignment,
                      value: '3',
                      label: 'Due',
                      color: Colors.orange,
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: StatCard(
                      icon: Icons.star,
                      value: '3.75',
                      label: 'GPA',
                      color: Colors.green,
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: StatCard(
                      icon: Icons.check_circle,
                      value: '92%',
                      label: 'Attendance',
                      color: Colors.purple,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // 3. Quick Actions Grid (2 x 2)
              _title(context, 'Quick Actions'),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true, // grid takes only the height it needs
                physics: const NeverScrollableScrollPhysics(), // page scroll handles scrolling
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.6,
                children: const [
                  QuickActionCard(
                    icon: Icons.calendar_month,
                    label: 'Schedule',
                  ),
                  QuickActionCard(icon: Icons.local_library, label: 'Library'),
                  QuickActionCard(icon: Icons.grade, label: 'Grades'),
                  QuickActionCard(icon: Icons.mail, label: 'Messages'),
                ],
              ),
              const SizedBox(height: 24),

              // 4. Recent Activity (vertical list)
              _title(context, 'Recent Activity'),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: activities.length,
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: ActivityItem(activity: activities[index]),
                ),
              ),
              const SizedBox(height: 24),

              // 5. My Courses (horizontal list)
              _title(context, 'My Courses'),
              SizedBox(
                height: 210, // fixed height is required for a horizontal list
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: courses.length,
                  itemBuilder: (context, index) => Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: CourseCard(course: courses[index]),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
