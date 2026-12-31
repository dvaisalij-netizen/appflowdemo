import 'package:material_ui/material_ui.dart';

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Safety guide')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _GuideCard(
            title: 'Before an emergency',
            icon: Icons.checklist,
            text: 'Know two exits, the nearest stairs, your assembly point, and any mobility needs.',
          ),
          _GuideCard(
            title: 'When an alarm sounds',
            icon: Icons.notifications_active,
            text: 'Stop what you are doing, stay calm, and begin evacuation immediately unless told otherwise.',
          ),
          _GuideCard(
            title: 'Use stairs, never elevators',
            icon: Icons.stairs,
            text: 'Elevators can fail or fill with smoke. Use the nearest safe stairwell and keep moving.',
          ),
          _GuideCard(
            title: 'Smoke and fire',
            icon: Icons.air,
            text: 'Stay low where smoke is present. If a route has smoke or heat, turn back and use another exit.',
          ),
          _GuideCard(
            title: 'At the assembly point',
            icon: Icons.groups,
            text: 'Move away from the building, check in with your group, and tell responders about anyone missing.',
          ),
          _GuideCard(
            title: 'Call for help',
            icon: Icons.phone_in_talk,
            text: 'Call your local emergency number. Give your location, building, floor, and hazards clearly.',
          ),
        ],
      ),
    );
  }
}

class _GuideCard extends StatelessWidget {
  const _GuideCard({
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
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(text),
        ),
      ),
    );
  }
}
