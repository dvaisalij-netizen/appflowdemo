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
              title: const Text('Primary outdoor assembly point'),
              subtitle: Text(
                '$assemblyPoint — designated outdoor gathering area away from the building.',
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Card(
            child: ListTile(
              leading: CircleAvatar(child: Icon(Icons.location_on_outlined)),
              title: Text('East parking backup point'),
              subtitle: Text(
                'Outdoor gathering area across the east parking lane. Use when the primary point is unsafe.',
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Card(
            child: ListTile(
              leading: CircleAvatar(child: Icon(Icons.groups)),
              title: Text('South field backup point'),
              subtitle: Text(
                'Open outdoor field south of the building. Use when directed by responders.',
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
