import 'package:material_ui/material_ui.dart';

class AccessibilitySupportScreen extends StatelessWidget {
  const AccessibilitySupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Accessibility Support')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _SupportCard(
            title: 'People with mobility disabilities',
            icon: Icons.accessible,
            text: 'Do not use elevators during fire or evacuation alerts. Move to an approved refuge area and notify the fire warden or security desk. A trained assistant should stay with you and relay your location to responders.',
          ),
          _SupportCard(
            title: 'Elderly residents',
            icon: Icons.elderly,
            text: 'Use a buddy or assigned assistant. Move slowly, rest at safe refuge points if needed, and avoid rushing or crowding stairways.',
          ),
          _SupportCard(
            title: 'People who need assistance',
            icon: Icons.groups,
            text: 'Ask a designated evacuation assistant to help. Communicate the person’s location, mobility needs, medical equipment, and preferred assistance.',
          ),
          _SupportCard(
            title: 'Visual or hearing impairments',
            icon: Icons.visibility,
            text: 'Use touch, verbal directions, or vibration alerts. Assign a buddy to explain alarms, exits, and responder instructions.',
          ),
          _SupportCard(
            title: 'Refuge areas',
            icon: Icons.meeting_room,
            text: 'Use only designated fire-rated refuge areas. Keep the door closed, call emergency services or security, and wait for trained responders.',
          ),
          _SupportCard(
            title: 'Never leave anyone behind',
            icon: Icons.volunteer_activism,
            text: 'Report the person’s exact location to responders. Do not carry someone down stairs unless trained and it is safe.',
          ),
        ],
      ),
    );
  }
}

class _SupportCard extends StatelessWidget {
  const _SupportCard({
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
