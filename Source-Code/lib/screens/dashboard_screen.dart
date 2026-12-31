import 'package:material_ui/material_ui.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.buildingName,
    required this.currentFloor,
    required this.assemblyPoint,
    required this.onStartEvacuation,
    required this.onEditBuilding,
  });

  final String buildingName;
  final String currentFloor;
  final String assemblyPoint;
  final VoidCallback onStartEvacuation;
  final VoidCallback onEditBuilding;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Text(
            'Evacuationflow',
            style: Theme.of(context).textTheme.headlineMedium
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Safe evacuation guidance',
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [colors.primary, colors.tertiary],
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'EMERGENCY?',
                  style: TextStyle(
                    color: Colors.white70,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Start guided evacuation now',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 18),
                FilledButton.icon(
                  onPressed: onStartEvacuation,
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: colors.error,
                  ),
                  icon: const Icon(Icons.emergency),
                  label: const Text('Start evacuation'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'Current plan',
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.apartment)),
              title: Text(buildingName),
              subtitle: Text('$currentFloor • Assembly: $assemblyPoint'),
              trailing: IconButton(
                onPressed: onEditBuilding,
                icon: const Icon(Icons.edit_outlined),
              ),
            ),
          ),
          const SizedBox(height: 14),
          const Card(
            child: ListTile(
              leading: CircleAvatar(child: Icon(Icons.info_outline)),
              title: Text('Emergency reminder'),
              subtitle: Text(
                'Do not use elevators. Move away from smoke and follow marked exits.',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
