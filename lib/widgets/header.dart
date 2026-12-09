import 'package:material_ui/material_ui.dart';

import '../dashboard_data.dart';

class Header extends StatelessWidget {
  final String studentName;
  final String university;
  final String? greeting;

  const Header({
    super.key,
    this.studentName = 'Saron Kebede',
    this.university = 'Jimma University',
    this.greeting,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final softText = scheme.onPrimary.withValues(alpha: 0.8);
    final greetingText = greeting ?? getGreeting(DateTime.now().hour);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: scheme.primary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  greetingText,
                  style: TextStyle(color: softText, fontSize: 14),
                ),
                const SizedBox(height: 4),
                Text(
                  studentName,
                  style: TextStyle(
                    color: scheme.onPrimary,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(Icons.school, size: 16, color: softText),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        university,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: softText),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const CircleAvatar(
            radius: 32,
            backgroundColor: Colors.white,
            backgroundImage: AssetImage('assets/profile.jpg'),
          ),
        ],
      ),
    );
  }
}
