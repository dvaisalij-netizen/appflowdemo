import 'package:material_ui/material_ui.dart';

class EmergencyExitsScreen extends StatelessWidget {
  const EmergencyExitsScreen({super.key, required this.currentFloor});

  final String currentFloor;

  List<_Exit> get _exits => [
    _Exit(
      label: 'EXIT E1 — North Staircase',
      location: '$currentFloor • North corridor',
      description:
          'Primary designated exit. Follow the north corridor to Staircase A.',
      icon: Icons.exit_to_app,
    ),
    _Exit(
      label: 'EXIT E2 — South Staircase',
      location: '$currentFloor • South corridor',
      description: 'Secondary designated exit. Follow the south corridor to Staircase B.',
      icon: Icons.alt_route,
    ),
    _Exit(
      label: 'EXIT E3 — East Exterior Exit',
      location: '$currentFloor • East corridor',
      description:
          'External exit route when the east corridor is clear and safe.',
      icon: Icons.door_front_door,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Emergency Exits')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Available exits for $currentFloor',
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          const Text(
            'Use only exits whose route is clear, safe, and directed by responders.',
          ),
          const SizedBox(height: 16),
          for (final exit in _exits)
            Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: CircleAvatar(child: Icon(exit.icon)),
                title: Text(
                  exit.label,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text('${exit.location}\n${exit.description}'),
                ),
              ),
            ),
          const Card(
            child: ListTile(
              leading: CircleAvatar(child: Icon(Icons.warning_amber)),
              title: Text('Exit safety'),
              subtitle: Text(
                'Do not use an exit with smoke, heat, flames, damage, or blocked access.',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Exit {
  const _Exit({
    required this.label,
    required this.location,
    required this.description,
    required this.icon,
  });
  final String label;
  final String location;
  final String description;
  final IconData icon;
}
