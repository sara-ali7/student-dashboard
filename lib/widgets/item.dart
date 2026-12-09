import 'package:material_ui/material_ui.dart';

import '../dashboard_data.dart';

class ActivityItem extends StatelessWidget {
  final Activity activity;
  final VoidCallback? onTap;

  const ActivityItem({super.key, required this.activity, this.onTap});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final done = activity.isDone;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: done ? Colors.green.shade50 : scheme.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  done ? Icons.check_circle : activity.icon,
                  color: done ? Colors.green : scheme.primary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      activity.title,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        decoration: done ? TextDecoration.lineThrough : null,
                        color: done ? Colors.black45 : Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      done ? '${activity.time} • Done' : activity.time,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                done ? Icons.check_box : Icons.check_box_outline_blank,
                color: done ? Colors.green : Colors.black38,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
