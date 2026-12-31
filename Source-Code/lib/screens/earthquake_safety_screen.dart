import 'package:material_ui/material_ui.dart';

class EarthquakeSafetyScreen extends StatelessWidget {
  const EarthquakeSafetyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Earthquake Safety')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _EarthquakeCard(
            title: 'During shaking',
            icon: Icons.warning_amber,
            text: 'Drop to your hands and knees. Cover your head and neck under sturdy furniture or against an interior wall. Hold on until shaking stops.',
          ),
          _EarthquakeCard(
            title: 'Stay away from hazards',
            icon: Icons.window,
            text: 'Move away from windows, glass, shelves, hanging objects, and heavy furniture that may fall.',
          ),
          _EarthquakeCard(
            title: 'Do not use elevators',
            icon: Icons.elevator,
            text: 'Never enter an elevator during shaking or immediately after an earthquake.',
          ),
          _EarthquakeCard(
            title: 'When shaking stops',
            icon: Icons.check_circle_outline,
            text: 'Check for fire, smoke, gas smell, damage, and blocked exits. Use stairs only when the route is safe.',
          ),
          _EarthquakeCard(
            title: 'Evacuate when safe',
            icon: Icons.directions_run,
            text: 'Leave by an approved safe route. Watch for falling debris and avoid damaged walls, stairs, and exterior hazards.',
          ),
          _EarthquakeCard(
            title: 'At assembly',
            icon: Icons.groups,
            text: 'Go to the designated outdoor assembly location, check in, and follow official instructions.',
          ),
        ],
      ),
    );
  }
}

class _EarthquakeCard extends StatelessWidget {
  const _EarthquakeCard({
    required this.title,
    required this.icon,
    required this.text,
  });
  final String title;
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(child: Icon(icon)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(text),
        ),
      ),
    );
  }
}
