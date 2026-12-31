import 'package:material_ui/material_ui.dart';

class ExitRoutesScreen extends StatelessWidget {
  const ExitRoutesScreen({super.key, required this.currentFloor});

  final String currentFloor;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exit Routes')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Current location: $currentFloor',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 14),
          const _RouteCard(
            title: 'Primary exit',
            route: 'Nearest marked exit → main stairwell → ground floor → assembly point',
            icon: Icons.exit_to_app,
          ),
          const _RouteCard(
            title: 'Secondary exit',
            route: 'Alternate marked exit → secondary stairwell → ground floor → assembly point',
            icon: Icons.alt_route,
          ),
          const Card(
            child: ListTile(
              leading: CircleAvatar(child: Icon(Icons.warning_amber)),
              title: Text('If a route is unsafe'),
              subtitle: Text(
                'Turn back. Do not pass smoke, heat, flames, damaged walls, or blocked doors.',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RouteCard extends StatelessWidget {
  const _RouteCard({
    required this.title,
    required this.route,
    required this.icon,
  });
  final String title;
  final String route;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(child: Icon(icon)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(route),
        ),
      ),
    );
  }
}
