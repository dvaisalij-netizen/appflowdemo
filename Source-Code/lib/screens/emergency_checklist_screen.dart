import 'package:material_ui/material_ui.dart';

class EmergencyChecklistScreen extends StatefulWidget {
  const EmergencyChecklistScreen({super.key});

  @override
  State<EmergencyChecklistScreen> createState() =>
      _EmergencyChecklistScreenState();
}

class _EmergencyChecklistScreenState extends State<EmergencyChecklistScreen> {
  final Set<int> _completed = {};

  static const _steps = <String>[
    'Stay calm and stop what you are doing.',
    'Raise the alarm or follow the official emergency announcement.',
    'Leave belongings behind and move away from danger.',
    'Use the nearest safe marked exit.',
    'Use stairs; never use elevators during evacuation.',
    'Stay low if smoke is present.',
    'Move to the designated outdoor assembly point.',
    'Check in and report anyone missing.',
    'Do not re-enter until officials declare it safe.',
  ];

  @override
  Widget build(BuildContext context) {
    final progress = _completed.length / _steps.length;
    return Scaffold(
      appBar: AppBar(title: const Text('Evacuation Checklist')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            '${_completed.length} of ${_steps.length} steps completed',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(value: progress),
          const SizedBox(height: 16),
          for (var i = 0; i < _steps.length; i++)
            Card(
              child: CheckboxListTile(
                value: _completed.contains(i),
                onChanged: (value) => setState(
                  () =>
                      value == true ? _completed.add(i) : _completed.remove(i),
                ),
                title: Text(
                  '${i + 1}. ${_steps[i]}',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ),
          const SizedBox(height: 8),
          if (_completed.length == _steps.length)
            const Card(
              child: ListTile(
                leading: CircleAvatar(child: Icon(Icons.check_circle)),
                title: Text('Checklist complete'),
                subtitle: Text(
                  'Continue following official responder instructions.',
                ),
              ),
            ),
        ],
      ),
    );
  }
}
