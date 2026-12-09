import 'package:material_ui/material_ui.dart';

import 'dashboard_data.dart';
import 'widgets/action.dart';
import 'widgets/course.dart';
import 'widgets/header.dart';
import 'widgets/item.dart';
import 'widgets/stat.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late List<Activity> _activities;
  late List<Course> _courses;

  @override
  void initState() {
    super.initState();
    _activities = List.of(initialActivities);
    _courses = List.of(initialCourses);
  }

  void _toggleActivity(int index) {
    setState(() {
      final current = _activities[index];
      _activities[index] = current.copyWith(isDone: !current.isDone);
    });
  }

  void _advanceCourseWeek(int index) {
    final course = _courses[index];
    if (course.isCompleted) {
      _showMessage('${course.title} is already completed!');
      return;
    }

    setState(() {
      _courses[index] = course.copyWith(week: course.week + 1);
    });

    if (_courses[index].isCompleted) {
      _showMessage('Congrats! Completed ${course.title}.');
    }
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  void _handleQuickAction(String label) {
    final List<String> details;
    switch (label) {
      case 'Schedule':
        details = const [
          '09:00 AM - Mobile App Development',
          '11:00 AM - Database Systems',
          '02:00 PM - Software Engineering',
        ];
      case 'Library':
        details = const [
          'Clean Code (Borrowed - Due Friday)',
          'Database Internals (Available)',
        ];
      case 'Grades':
        details = [
          for (final c in _courses)
            '${c.title}: ${c.grade.toStringAsFixed(1)}',
          'Overall GPA: ${calculateGpa(_courses).toStringAsFixed(2)}',
        ];
      case 'Messages':
        details = const [
          'Advisor: Office hours moved to 3:00 PM.',
          'Mr. Abebe: Lab 4 guidelines uploaded.',
        ];
      default:
        details = const ['No details available.'];
    }

    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(label),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final line in details)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text('• $line'),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  // Open a dialog to add a new activity and wait for the returned title.
  Future<void> _openAddActivityDialog() async {
    final newTitle = await showDialog<String>(
      context: context,
      builder: (_) => const _AddActivityDialog(),
    );
    if (newTitle == null || newTitle.isEmpty) return;

    setState(() {
      _activities.insert(0, Activity(Icons.task_alt, newTitle, 'Just now'));
    });
    _showMessage('Added "$newTitle"');
  }

  // Small helper for the section headings.
  Widget _title(BuildContext context, String text, {Widget? trailing}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          ?trailing,
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pendingCount = countPendingActivities(_activities);
    final gpaText = calculateGpa(_courses).toStringAsFixed(2);
    final progressText = '${averageCourseProgress(_courses)}%';

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Header(),
              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: StatCard(
                      icon: Icons.menu_book,
                      value: '${_courses.length}',
                      label: 'Courses',
                      color: Colors.indigo,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: StatCard(
                      icon: Icons.assignment,
                      value: '$pendingCount',
                      label: 'Due',
                      color: Colors.orange,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: StatCard(
                      icon: Icons.star,
                      value: gpaText,
                      label: 'GPA',
                      color: Colors.green,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: StatCard(
                      icon: Icons.trending_up,
                      value: progressText,
                      label: 'Progress',
                      color: Colors.purple,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              _title(context, 'Quick Actions'),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.6,
                children: [
                  QuickActionCard(
                    icon: Icons.calendar_month,
                    label: 'Schedule',
                    onTap: () => _handleQuickAction('Schedule'),
                  ),
                  QuickActionCard(
                    icon: Icons.local_library,
                    label: 'Library',
                    onTap: () => _handleQuickAction('Library'),
                  ),
                  QuickActionCard(
                    icon: Icons.grade,
                    label: 'Grades',
                    onTap: () => _handleQuickAction('Grades'),
                  ),
                  QuickActionCard(
                    icon: Icons.mail,
                    label: 'Messages',
                    onTap: () => _handleQuickAction('Messages'),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              _title(
                context,
                'Recent Activity',
                trailing: TextButton.icon(
                  onPressed: _openAddActivityDialog,
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Add'),
                ),
              ),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _activities.length,
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: ActivityItem(
                    activity: _activities[index],
                    onTap: () => _toggleActivity(index),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              _title(context, 'My Courses'),
              SizedBox(
                height: 215,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _courses.length,
                  itemBuilder: (context, index) => Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: CourseCard(
                      course: _courses[index],
                      onTap: () => _advanceCourseWeek(index),
                    ),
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

class _AddActivityDialog extends StatefulWidget {
  const _AddActivityDialog();

  @override
  State<_AddActivityDialog> createState() => _AddActivityDialogState();
}

class _AddActivityDialogState extends State<_AddActivityDialog> {
  final _controller = TextEditingController();
  String? _errorText;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final title = _controller.text.trim();
    if (title.isEmpty) {
      setState(() => _errorText = 'Please enter an activity title');
      return;
    }
    Navigator.of(context).pop(title);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Activity'),
      content: TextField(
        controller: _controller,
        autofocus: true,
        textInputAction: TextInputAction.done,
        onChanged: (_) {
          if (_errorText != null) {
            setState(() => _errorText = null);
          }
        },
        onSubmitted: (_) => _submit(),
        decoration: InputDecoration(
          hintText: 'e.g. Study for Database Quiz',
          errorText: _errorText,
          border: const OutlineInputBorder(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(onPressed: _submit, child: const Text('Add')),
      ],
    );
  }
}
