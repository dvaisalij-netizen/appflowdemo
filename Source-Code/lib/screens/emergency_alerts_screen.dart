import 'package:material_ui/material_ui.dart';

class EmergencyAlertsScreen extends StatelessWidget {
  const EmergencyAlertsScreen({super.key});

  static const _alerts = <_Alert>[
    _Alert(
      'Building evacuation — fire alarm',
      'Official building announcement',
      '10:15 AM',
      'Evacuate immediately using the nearest safe stairwell. Do not use elevators. Proceed to the primary outdoor assembly point.',
      Icons.local_fire_department,
    ),
    _Alert(
      'Earthquake safety',
      'Official building announcement',
      '10:05 AM',
      'Drop, cover, and hold on. When shaking stops, check for damage and evacuate only when the route is safe.',
      Icons.landscape,
    ),
    _Alert(
      'All-clear',
      'Official building announcement',
      '09:50 AM',
      'The building has been inspected. Re-entry is permitted only when security confirms the all-clear.',
      Icons.check_circle,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Emergency Alerts')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(
            child: ListTile(
              leading: CircleAvatar(child: Icon(Icons.campaign)),
              title: Text('Official announcements'),
              subtitle: Text(
                'Sample building alerts shown for demonstration. Confirm live announcements with building security.',
              ),
            ),
          ),
          const SizedBox(height: 14),
          for (final alert in _alerts)
            Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: CircleAvatar(child: Icon(alert.icon)),
                title: Text(
                  alert.title,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    '${alert.source} • ${alert.time}\n\n${alert.message}',
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Alert {
  const _Alert(this.title, this.source, this.time, this.message, this.icon);
  final String title;
  final String source;
  final String time;
  final String message;
  final IconData icon;
}
