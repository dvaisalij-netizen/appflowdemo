import 'package:material_ui/material_ui.dart';

class EmergencyInstructionsScreen extends StatelessWidget {
  const EmergencyInstructionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Emergency Instructions')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _InstructionCard(
            title: 'Fire',
            icon: Icons.local_fire_department,
            steps: 'Raise the alarm. Leave immediately. Use stairs, never elevators. Stay low if smoke is present. Go to the designated assembly point.',
          ),
          _InstructionCard(
            title: 'Earthquake',
            icon: Icons.landscape,
            steps: 'Drop, cover, and hold on. Stay away from windows and heavy objects. When shaking stops and it is safe, evacuate using stairs.',
          ),
          _InstructionCard(
            title: 'Medical emergency',
            icon: Icons.medical_services,
            steps: 'Call emergency services. Send someone to meet responders. Do not move an injured person unless there is immediate danger.',
          ),
          _InstructionCard(
            title: 'Gas or chemical hazard',
            icon: Icons.air,
            steps: 'Do not switch lights or create sparks. Leave the area, warn others, and call emergency services from a safe location.',
          ),
          _InstructionCard(
            title: 'Security threat',
            icon: Icons.security,
            steps: 'Move away from danger, follow official instructions, and avoid obstructing responders. Call emergency services when safe.',
          ),
          _InstructionCard(
            title: 'Other building emergency',
            icon: Icons.warning_amber,
            steps: 'Stay calm, follow alarms and official announcements, use safe exits, and report missing persons at the assembly point.',
          ),
        ],
      ),
    );
  }
}

class _InstructionCard extends StatelessWidget {
  const _InstructionCard({
    required this.title,
    required this.icon,
    required this.steps,
  });
  final String title;
  final IconData icon;
  final String steps;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(child: Icon(icon)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(steps),
        ),
      ),
    );
  }
}
