import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ResponsibilityAssignmentScreen extends StatefulWidget {
  const ResponsibilityAssignmentScreen({super.key});

  @override
  State<ResponsibilityAssignmentScreen> createState() =>
      _ResponsibilityAssignmentScreenState();
}

class _ResponsibilityAssignmentScreenState
    extends State<ResponsibilityAssignmentScreen> {
  static const _roles = <String>[
    'Building Manager',
    'Fire Warden',
    'Floor Warden',
    'Security Desk',
    'Accessibility Coordinator',
  ];
  static const _people = <String>[
    'Maya Chen',
    'Omar Rahman',
    'Lena Ortiz',
    'Sam Wilson',
    'Priya Shah',
  ];
  final Map<String, String> _assignments = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      for (final role in _roles) {
        _assignments[role] = prefs.getString('role_$role') ?? 'Unassigned';
      }
    });
  }

  Future<void> _assign(String role, String person) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('role_$role', person);
    if (!mounted) return;
    setState(() => _assignments[role] = person);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Emergency Role Assignment')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(
            child: ListTile(
              leading: CircleAvatar(child: Icon(Icons.admin_panel_settings)),
              title: Text('Authorized administrators'),
              subtitle: Text(
                'Only authorized building administrators should assign emergency responsibilities. Changes are saved on this device.',
              ),
            ),
          ),
          const SizedBox(height: 14),
          for (final role in _roles)
            Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      role,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      initialValue: _assignments[role] == 'Unassigned'
                          ? null
                          : _assignments[role],
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'Assigned person',
                      ),
                      items: _people
                          .map(
                            (person) => DropdownMenuItem(
                              value: person,
                              child: Text(person),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        if (value != null) _assign(role, value);
                      },
                    ),
                    const SizedBox(height: 6),
                    Text('Current: ${_assignments[role] ?? 'Unassigned'}'),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
