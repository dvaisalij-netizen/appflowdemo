import 'package:material_ui/material_ui.dart';

class AssemblyPointsScreen extends StatelessWidget {
  const AssemblyPointsScreen({super.key, required this.assemblyPoint});

  final String assemblyPoint;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Assembly Points')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.place)),
              title: const Text('Primary assembly point'),
              subtitle: Text(assemblyPoint),
            ),
          ),
          const SizedBox(height: 12),
          const Card(
            child: ListTile(
              leading: CircleAvatar(child: Icon(Icons.location_on_outlined)),
              title: Text('Backup assembly point'),
              subtitle: Text(
                'Use a safe area across the street or another location directed by responders.',
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Card(
            child: ListTile(
              leading: CircleAvatar(child: Icon(Icons.groups)),
              title: Text('At assembly'),
              subtitle: Text(
                'Move away from the building, check in, and report anyone missing to responders.',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
