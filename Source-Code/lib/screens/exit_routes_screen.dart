import 'package:material_ui/material_ui.dart';

class ExitRoutesScreen extends StatefulWidget {
  const ExitRoutesScreen({super.key, required this.currentFloor});

  final String currentFloor;

  @override
  State<ExitRoutesScreen> createState() => _ExitRoutesScreenState();
}

class _ExitRoutesScreenState extends State<ExitRoutesScreen> {
  final Set<int> _completed = {};

  List<String> get _route => [
    'Start at ${widget.currentFloor}',
    'Move to the nearest marked corridor',
    'Follow the approved direction to Staircase A',
    'Use stairs downward; never use elevators',
    'Exit through designated East Safe Exit',
    'Move to the outdoor assembly point',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exit Route')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Verified route from ${widget.currentFloor}',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 14),
          const Card(
            child: ListTile(
              leading: CircleAvatar(child: Icon(Icons.verified)),
              title: Text('VERIFIED APPROVED ROUTE'),
              subtitle: Text(
                'Follow this route unless smoke, fire, heat, damage, or responders make it unsafe.',
              ),
            ),
          ),
          const SizedBox(height: 12),
          for (var i = 0; i < _route.length; i++)
            Card(
              child: CheckboxListTile(
                value: _completed.contains(i),
                onChanged: (value) => setState(
                  () =>
                      value == true ? _completed.add(i) : _completed.remove(i),
                ),
                title: Text(
                  '${i + 1}. ${_route[i]}',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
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
