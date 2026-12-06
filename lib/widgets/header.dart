import 'package:material_ui/material_ui.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final softText = scheme.onPrimary.withValues(alpha: 0.8);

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
                  'Good Morning',
                  style: TextStyle(color: softText, fontSize: 14),
                ),
                const SizedBox(height: 4),
                Text(
                  'Hana Tesfaye', // TODO: put your own name here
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
                        'Addis Ababa University',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: softText),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // To use a photo instead of initials, replace the CircleAvatar below with:
          // const CircleAvatar(radius: 32, backgroundImage: AssetImage('assets/images/profile.png'))
          const CircleAvatar(
            radius: 32,
            backgroundColor: Colors.white,
            child: Text(
              'HT',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF3F51B5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
