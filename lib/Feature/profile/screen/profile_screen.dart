import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../apputtil/widgets/apex_panel.dart';
import '../../../apputtil/widgets/section_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.onToggleTheme});
  final ValueChanged<BuildContext> onToggleTheme;

  @override
  Widget build(BuildContext context) => SectionScreen(
    title: 'PROFILE',
    children: [
      const ApexPanel(
        child: ListTile(
          leading: Icon(Icons.person_outline),
          title: Text('Guest'),
          subtitle: Text('Offline preview'),
        ),
      ),
      ApexPanel(
        child: ListTile(
          leading: Icon(
            Theme.of(context).brightness == Brightness.dark
                ? Icons.dark_mode_outlined
                : Icons.light_mode_outlined,
          ),
          title: const Text('Appearance'),
          subtitle: Text(
            Theme.of(context).brightness == Brightness.dark
                ? 'Dark mode'
                : 'Light mode',
          ),
          trailing: Builder(
            builder: (switchContext) => Switch(
              value: Theme.of(switchContext).brightness == Brightness.dark,
              onChanged: (_) => onToggleTheme(switchContext),
            ),
          ),
        ),
      ),
      OutlinedButton(
        onPressed: () => context.go('/'),
        child: const Text('Back to welcome'),
      ),
    ],
  );
}
