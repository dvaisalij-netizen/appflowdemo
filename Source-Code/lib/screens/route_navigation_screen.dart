import 'package:material_ui/material_ui.dart';

class RouteNavigationScreen extends StatefulWidget {
  const RouteNavigationScreen({super.key, required this.currentFloor});

  final String currentFloor;

  @override
  State<RouteNavigationScreen> createState() => _RouteNavigationScreenState();
}

class _RouteNavigationScreenState extends State<RouteNavigationScreen> {
  late String _location;
  final Set<int> _completed = {};

  List<String> get _locations => [
    '${widget.currentFloor} • Room 301',
    '${widget.currentFloor} • Corridor C',
    '${widget.currentFloor} • Staircase A',
    '${widget.currentFloor} • Room 302',
    '${widget.currentFloor} • Corridor D',
    '${widget.currentFloor} • Staircase B',
    '${widget.currentFloor} • Lobby',
  ];

  List<String> get _route {
    final location = _location.toLowerCase();
    if (location.contains('room 301')) {
      return [
        'Room 301 → Corridor C',
        'Corridor C → Staircase A',
        'Staircase A → Ground floor',
        'Ground floor → East Safe Exit',
        'East Safe Exit → Outdoor assembly point',
      ];
    }
    if (location.contains('corridor d') || location.contains('room 302')) {
      return [
        'Current location → Corridor D',
        'Corridor D → Staircase B',
        'Staircase B → Ground floor',
        'Ground floor → West Safe Exit',
        'West Safe Exit → Outdoor assembly point',
      ];
    }
    if (location.contains('staircase b')) {
      return [
        'Staircase B → Ground floor',
        'Ground floor → West Safe Exit',
        'West Safe Exit → Outdoor assembly point',
      ];
    }
    if (location.contains('staircase a')) {
      return [
        'Staircase A → Ground floor',
        'Ground floor → East Safe Exit',
        'East Safe Exit → Outdoor assembly point',
      ];
    }
    if (location.contains('lobby')) {
      return [
        'Lobby → Ground corridor',
        'Ground corridor → East Safe Exit',
        'East Safe Exit → Outdoor assembly point',
      ];
    }
    return [
      'Current location → Corridor C',
      'Corridor C → Staircase A',
      'Staircase A → Ground floor',
      'Ground floor → East Safe Exit',
      'East Safe Exit → Outdoor assembly point',
    ];
  }

  @override
  void initState() {
    super.initState();
    _location = '${widget.currentFloor} • Corridor C';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Route Navigation')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Select your current location',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _location,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Current location',
            ),
            items: _locations
                .map(
                  (location) =>
                      DropdownMenuItem(value: location, child: Text(location)),
                )
                .toList(),
            onChanged: (value) {
              if (value == null) return;
              setState(() {
                _location = value;
                _completed.clear();
              });
            },
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.verified)),
              title: const Text('APPROVED ROUTE TO NEAREST SAFE EXIT'),
              subtitle: Text(
                'From $_location to the nearest designated safe exit.',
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
          const SizedBox(height: 10),
          const Card(
            child: ListTile(
              leading: CircleAvatar(child: Icon(Icons.warning_amber)),
              title: Text('Route safety'),
              subtitle: Text(
                'If smoke, heat, fire, damage, or responders make this route unsafe, stop and use the alternate approved route.',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
