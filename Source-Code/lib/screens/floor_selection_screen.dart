import 'package:material_ui/material_ui.dart';

class FloorSelectionScreen extends StatefulWidget {
  const FloorSelectionScreen({
    super.key,
    required this.numberOfFloors,
    required this.currentFloor,
    required this.onSelectFloor,
    required this.onOpenFloorPlan,
  });

  final String numberOfFloors;
  final String currentFloor;
  final Future<void> Function(String) onSelectFloor;
  final void Function(String) onOpenFloorPlan;

  @override
  State<FloorSelectionScreen> createState() => _FloorSelectionScreenState();
}

class _FloorSelectionScreenState extends State<FloorSelectionScreen> {
  late String _selectedFloor;

  @override
  void initState() {
    super.initState();
    _selectedFloor = widget.currentFloor;
  }

  List<String> get _floors {
    final parsed = int.tryParse(widget.numberOfFloors);
    final count = parsed == null || parsed < 1
        ? 10
        : parsed.clamp(1, 50).toInt();
    return ['Ground floor', ...List.generate(count, (i) => 'Floor ${i + 1}')];
  }

  Map<String, String> get _evacuationInfo {
    final floor = _selectedFloor.toLowerCase();
    if (floor.contains('ground')) {
      return {
        'Exit direction': 'Move toward the nearest exterior exit.',
        'Stairwell':
            'Use stairs only if directed; exterior exits may be closest.',
        'Assembly': 'Move away from the building to the assembly point.',
        'Hazard response':
            'Avoid smoke, fire, damaged doors, and blocked exits.',
      };
    }

    if (floor.contains('floor')) {
      final number = int.tryParse(
        RegExp(r'\d+').firstMatch(floor)?.group(0) ?? '',
      );
      if (number != null && number >= 5) {
        return {
          'Exit direction': 'Use the nearest safe stairwell and move downward.',
          'Stairwell': 'Keep right, move steadily, and let responders pass.',
          'Assembly':
              'Continue to the ground assembly point; do not stop on stairs.',
          'Hazard response': 'If smoke or heat blocks a route, turn back and use another stairwell.',
        };
      }
    }
    return {
      'Exit direction': 'Use the nearest marked exit toward a safe stairwell.',
      'Stairwell': 'Never use elevators during fire or evacuation alerts.',
      'Assembly': 'Proceed to the ground assembly point and check in.',
      'Hazard response':
          'Turn back from smoke, heat, flames, or blocked doors.',
    };
  }

  String get _approvedRoute {
    if (_selectedFloor.toLowerCase().contains('ground')) {
      return 'Exterior exit → outdoor assembly point';
    }
    return '$_selectedFloor corridor → Staircase A/B → ground floor → East/West Safe Exit → outdoor assembly point';
  }

  String get _approvedExit {
    if (_selectedFloor.toLowerCase().contains('ground')) {
      return 'EXIT E3 — East Exterior Exit';
    }
    return 'EXIT E1 — North Staircase / EXIT E2 — South Staircase';
  }

  @override
  Widget build(BuildContext context) {
    final info = _evacuationInfo;
    return Scaffold(
      appBar: AppBar(title: const Text('Floor Selection')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Select your current floor',
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          const Text(
            'The evacuation information updates for the selected floor.',
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: _floors.map((floor) {
              final selected = floor == _selectedFloor;
              return ChoiceChip(
                label: Text(floor),
                selected: selected,
                onSelected: (_) async {
                  setState(() => _selectedFloor = floor);
                  await widget.onSelectFloor(floor);
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$_selectedFloor evacuation information',
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Approved route',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  Text(_approvedRoute),
                  const SizedBox(height: 10),
                  const Text(
                    'Emergency exit',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  Text(_approvedExit),
                  const SizedBox(height: 12),
                  for (final entry in info.entries)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            entry.key,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 3),
                          Text(entry.value),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          FilledButton.icon(
            onPressed: () => widget.onOpenFloorPlan(_selectedFloor),
            icon: const Icon(Icons.map_outlined),
            label: const Text('Open floor plan'),
          ),
        ],
      ),
    );
  }
}
