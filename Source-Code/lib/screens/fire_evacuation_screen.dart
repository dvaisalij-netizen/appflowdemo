import 'package:material_ui/material_ui.dart';

class FireEvacuationScreen extends StatelessWidget {
  const FireEvacuationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fire Evacuation')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _FireStep(
            number: '1',
            title: 'Raise the alarm',
            text:
                'Activate the nearest fire alarm and call emergency services.',
          ),
          _FireStep(
            number: '2',
            title: 'Leave immediately',
            text: 'Take no belongings. Close doors behind you without locking them.',
          ),
          _FireStep(
            number: '3',
            title: 'Use safe exits',
            text: 'Use the nearest marked exit. If smoke or heat blocks it, turn back and use another approved exit.',
          ),
          _FireStep(
            number: '4',
            title: 'Use stairways',
            text: 'Use stairs only. Never use elevators. Keep right, move steadily, and let responders pass.',
          ),
          _FireStep(
            number: '5',
            title: 'Stay low in smoke',
            text: 'If smoke is present, stay low and cover your mouth with a cloth if available.',
          ),
          _FireStep(
            number: '6',
            title: 'Go to assembly',
            text: 'Proceed to the designated outdoor assembly location. Stay away from roads and the building.',
          ),
          _FireStep(
            number: '7',
            title: 'Check in',
            text: 'Report missing people to responders. Do not re-enter until officials declare it safe.',
          ),
        ],
      ),
    );
  }
}

class _FireStep extends StatelessWidget {
  const _FireStep({
    required this.number,
    required this.title,
    required this.text,
  });
  final String number;
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(child: Text(number)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(text),
        ),
      ),
    );
  }
}
