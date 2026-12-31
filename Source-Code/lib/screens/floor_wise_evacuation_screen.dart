import 'package:material_ui/material_ui.dart';

class FloorWiseEvacuationScreen extends StatelessWidget {
  const FloorWiseEvacuationScreen({super.key, required this.numberOfFloors});

  final String numberOfFloors;

  List<String> get _floors {
    final parsed = int.tryParse(numberOfFloors);
    final count = parsed == null || parsed < 1
        ? 10
        : parsed.clamp(1, 50).toInt();
    return ['Ground floor', ...List.generate(count, (i) => 'Floor ${i + 1}')];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Floor-wise Evacuation')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Approved routes and emergency exits for every floor.',
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 14),
          for (final floor in _floors)
            Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ExpansionTile(
                leading: const CircleAvatar(child: Icon(Icons.layers)),
                title: Text(
                  floor,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
                childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                children: [
                  Text(
                    floor.toLowerCase().contains('ground')
                        ? 'Route: Exterior exit → outdoor assembly point'
                        : 'Route: $floor corridor → Staircase A/B → ground floor → safe exit → outdoor assembly point',
                  ),
                  const SizedBox(height: 8),
                  Text(
                    floor.toLowerCase().contains('ground')
                        ? 'Exits: EXIT E3 — East Exterior Exit'
                        : 'Exits: EXIT E1 — North Staircase / EXIT E2 — South Staircase',
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Use stairs only. If smoke, heat, fire, damage, or responders make a route unsafe, use the alternate approved route.',
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
