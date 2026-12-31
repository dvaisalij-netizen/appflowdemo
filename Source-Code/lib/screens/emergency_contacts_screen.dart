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
          _ContactCard(
            title: 'Emergency services',
            number: '112',
            icon: Icons.emergency,
            onTap: () => _call(context, '112'),
          ),
          _ContactCard(
            title: 'Fire service',
            number: 'Local fire department',
            icon: Icons.local_fire_department,
            onTap: () => _call(context, '112'),
          ),
          _ContactCard(
            title: 'Police',
            number: 'Local police',
            icon: Icons.local_police,
            onTap: () => _call(context, '112'),
          ),
          _ContactCard(
            title: 'Ambulance',
            number: 'Local ambulance',
            icon: Icons.medical_services,
            onTap: () => _call(context, '112'),
          ),
          const Card(
            child: ListTile(
              leading: CircleAvatar(child: Icon(Icons.info_outline)),
              title: Text('Building contacts'),
              subtitle: Text(
                'Add your building manager, security desk, and accessibility contact in the Building Plan.',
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
