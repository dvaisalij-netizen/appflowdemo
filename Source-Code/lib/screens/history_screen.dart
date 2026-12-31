import 'package:material_ui/material_ui.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key, required this.entries});

  final List<String> entries;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Evacuation history')),
      body: entries.isEmpty
          ? const Center(
              child: Text('No evacuation drills or emergencies recorded'),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: entries.length,
              itemBuilder: (_, index) {
                final parts = entries[index].split('|');
                final date = parts.isNotEmpty
                    ? DateTime.tryParse(parts.first)
                    : null;
                final result = parts.length > 1 ? parts[1] : 'Completed';
                final building = parts.length > 2 ? parts[2] : 'Building';
                final floor = parts.length > 3 ? parts[3] : '';
                return Card(
                  child: ListTile(
                    leading: const CircleAvatar(
                      child: Icon(Icons.check_circle_outline),
                    ),
                    title: Text('$building • $floor'),
                    subtitle: Text(
                      '$result • ${date == null ? 'Saved' : date.toLocal().toString().substring(0, 16)}',
                    ),
                  ),
                );
              },
            ),
    );
  }
}
