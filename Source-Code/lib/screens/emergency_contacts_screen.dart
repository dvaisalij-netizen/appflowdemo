import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class EmergencyContactsScreen extends StatelessWidget {
  const EmergencyContactsScreen({super.key});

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
      appBar: AppBar(title: const Text('Emergency Contacts')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Building safety personnel',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          _ContactCard(
            title: 'Building safety officer',
            number: 'Maya Chen • 555-0101',
            icon: Icons.shield,
            onTap: () => _call(context, '5550101'),
          ),
          _ContactCard(
            title: 'Security personnel',
            number: 'Security desk • 555-0104',
            icon: Icons.security,
            onTap: () => _call(context, '5550104'),
          ),
          _ContactCard(
            title: 'Fire warden',
            number: 'Omar Rahman • 555-0102',
            icon: Icons.local_fire_department,
            onTap: () => _call(context, '5550102'),
          ),
          const SizedBox(height: 8),
          const Text(
            'Emergency services',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          _ContactCard(
            title: 'Emergency services',
            number: '112',
            icon: Icons.emergency,
            onTap: () => _call(context, '112'),
          ),
          _ContactCard(
            title: 'Fire service',
            number: 'Local fire department • 112',
            icon: Icons.local_fire_department,
            onTap: () => _call(context, '112'),
          ),
          _ContactCard(
            title: 'Police',
            number: 'Local police • 112',
            icon: Icons.local_police,
            onTap: () => _call(context, '112'),
          ),
          _ContactCard(
            title: 'Ambulance',
            number: 'Local ambulance • 112',
            icon: Icons.medical_services,
            onTap: () => _call(context, '112'),
          ),
          const Card(
            child: ListTile(
              leading: CircleAvatar(child: Icon(Icons.info_outline)),
              title: Text('Contact note'),
              subtitle: Text(
                'Building personnel details are sample contacts. Confirm current names and numbers with the building manager.',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactCard extends StatelessWidget {
  const _ContactCard({
    required this.title,
    required this.number,
    required this.icon,
    required this.onTap,
  });
  final String title;
  final String number;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(child: Icon(icon)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(number),
        trailing: const Icon(Icons.phone),
      ),
    );
  }
}
