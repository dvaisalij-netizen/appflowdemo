import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class ResponsiblePersonsScreen extends StatelessWidget {
  const ResponsiblePersonsScreen({super.key});

  static const _persons = <_Person>[
    _Person('Maya Chen', 'Building Manager', '555-0101', Icons.apartment),
    _Person(
      'Omar Rahman',
      'Fire Warden',
      '555-0102',
      Icons.local_fire_department,
    ),
    _Person('Lena Ortiz', 'Floor Wardens Lead', '555-0103', Icons.groups),
    _Person('Sam Wilson', 'Security Desk', '555-0104', Icons.security),
    _Person(
      'Priya Shah',
      'Accessibility Coordinator',
      '555-0105',
      Icons.accessible,
    ),
  ];

  Future<void> _call(BuildContext context, String number) async {
    final launched = await launchUrl(
      Uri.parse('tel:$number'),
      mode: LaunchMode.externalApplication,
    );
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open the phone dialer')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Responsible Persons')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Emergency personnel',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          const Text('Assigned emergency roles and contact information.'),
          const SizedBox(height: 14),
          for (final person in _persons)
            Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                onTap: () => _call(context, person.phone),
                leading: CircleAvatar(child: Icon(person.icon)),
                title: Text(
                  person.name,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
                subtitle: Text('${person.role}\n${person.phone}'),
                trailing: const Icon(Icons.phone),
              ),
            ),
          const Card(
            child: ListTile(
              leading: CircleAvatar(child: Icon(Icons.info_outline)),
              title: Text('Contact note'),
              subtitle: Text(
                'Use 112 for immediate emergency services. Building personnel details should be confirmed by the building manager.',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Person {
  const _Person(this.name, this.role, this.phone, this.icon);
  final String name;
  final String role;
  final String phone;
  final IconData icon;
}
