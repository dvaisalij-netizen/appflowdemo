import 'package:material_ui/material_ui.dart';

class BuildingScreen extends StatefulWidget {
  const BuildingScreen({
    super.key,
    required this.buildingName,
    required this.address,
    required this.numberOfFloors,
    required this.buildingInformation,
    required this.currentFloor,
    required this.assemblyPoint,
    required this.onSave,
  });

  final String buildingName;
  final String address;
  final String numberOfFloors;
  final String buildingInformation;
  final String currentFloor;
  final String assemblyPoint;
  final Future<void> Function(String, String, String, String, String, String)
  onSave;

  @override
  State<BuildingScreen> createState() => _BuildingScreenState();
}

class _BuildingScreenState extends State<BuildingScreen> {
  late final TextEditingController _name;
  late final TextEditingController _address;
  late final TextEditingController _floors;
  late final TextEditingController _information;
  late final TextEditingController _floor;
  late final TextEditingController _assembly;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.buildingName);
    _address = TextEditingController(text: widget.address);
    _floors = TextEditingController(text: widget.numberOfFloors);
    _information = TextEditingController(text: widget.buildingInformation);
    _floor = TextEditingController(text: widget.currentFloor);
    _assembly = TextEditingController(text: widget.assemblyPoint);
  }

  @override
  void didUpdateWidget(covariant BuildingScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.buildingName != widget.buildingName) {
      _name.text = widget.buildingName;
    }
    if (oldWidget.address != widget.address) {
      _address.text = widget.address;
    }
    if (oldWidget.numberOfFloors != widget.numberOfFloors) {
      _floors.text = widget.numberOfFloors;
    }
    if (oldWidget.buildingInformation != widget.buildingInformation) {
      _information.text = widget.buildingInformation;
    }
    if (oldWidget.currentFloor != widget.currentFloor) {
      _floor.text = widget.currentFloor;
    }
    if (oldWidget.assemblyPoint != widget.assemblyPoint) {
      _assembly.text = widget.assemblyPoint;
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _address.dispose();
    _floors.dispose();
    _information.dispose();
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
            controller: _address,
            decoration: const InputDecoration(
              labelText: 'Address',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _floors,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Number of floors',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _information,
            minLines: 3,
            maxLines: 5,
            decoration: const InputDecoration(
              labelText: 'Building information',
              hintText:
                  'Fire exits, stairwells, accessibility, security desk...',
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
                _address.text.trim().isEmpty
                    ? 'Address not set'
                    : _address.text.trim(),
                _floors.text.trim().isEmpty ? 'Not set' : _floors.text.trim(),
                _information.text.trim().isEmpty
                    ? 'No building information added'
                    : _information.text.trim(),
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
