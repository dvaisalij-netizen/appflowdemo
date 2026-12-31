import 'package:material_ui/material_ui.dart';

class BuildingScreen extends StatefulWidget {
  const BuildingScreen({
    super.key,
    required this.buildingName,
    required this.currentFloor,
    required this.assemblyPoint,
    required this.onSave,
  });

  final String buildingName;
  final String currentFloor;
  final String assemblyPoint;
  final Future<void> Function(String, String, String) onSave;

  @override
  State<BuildingScreen> createState() => _BuildingScreenState();
}

class _BuildingScreenState extends State<BuildingScreen> {
  late final TextEditingController _name;
  late final TextEditingController _floor;
  late final TextEditingController _assembly;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.buildingName);
    _floor = TextEditingController(text: widget.currentFloor);
    _assembly = TextEditingController(text: widget.assemblyPoint);
  }

  @override
  void dispose() {
    _name.dispose();
    _floor.dispose();
    _assembly.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Building plan')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Set your building details so evacuation steps use the right location.',
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _name,
            decoration: const InputDecoration(
              labelText: 'Building name',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _floor,
            decoration: const InputDecoration(
              labelText: 'Current floor or area',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _assembly,
            decoration: const InputDecoration(
              labelText: 'Assembly point',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 22),
          FilledButton.icon(
            onPressed: () async {
              await widget.onSave(
                _name.text.trim().isEmpty ? 'My building' : _name.text.trim(),
                _floor.text.trim().isEmpty
                    ? 'Ground floor'
                    : _floor.text.trim(),
                _assembly.text.trim().isEmpty
                    ? 'Main parking area'
                    : _assembly.text.trim(),
              );
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Building plan saved')),
              );
            },
            icon: const Icon(Icons.save_outlined),
            label: const Text('Save plan'),
          ),
        ],
      ),
    );
  }
}
