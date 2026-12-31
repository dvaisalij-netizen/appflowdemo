import 'package:material_ui/material_ui.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.buildingName,
    required this.address,
    required this.numberOfFloors,
    required this.buildingInformation,
    required this.currentFloor,
    required this.assemblyPoint,
    required this.onStartEvacuation,
    required this.onEditBuilding,
    required this.onOpenGuide,
    required this.onOpenEmergencyInstructions,
    required this.onOpenFireEvacuation,
    required this.onOpenEarthquakeSafety,
    required this.onOpenEmergencyAlerts,
    required this.onOpenEmergencyChecklist,
    required this.onOpenFloorWiseEvacuation,
    required this.onOpenAccessibilitySupport,
    required this.onOpenResponsibilityAssignment,
    required this.onOpenSafetyMap,
    required this.onOpenFloorDetails,
    required this.onOpenExitRoutes,
    required this.onOpenEmergencyExits,
    required this.onOpenRouteNavigation,
    required this.onOpenAssemblyPoints,
    required this.onOpenEmergencyContacts,
    required this.onOpenResponsiblePersons,
  });

  final String buildingName;
  final String address;
  final String numberOfFloors;
  final String buildingInformation;
  final String currentFloor;
  final String assemblyPoint;
  final VoidCallback onStartEvacuation;
  final VoidCallback onEditBuilding;
  final VoidCallback onOpenGuide;
  final VoidCallback onOpenEmergencyInstructions;
  final VoidCallback onOpenFireEvacuation;
  final VoidCallback onOpenEarthquakeSafety;
  final VoidCallback onOpenEmergencyAlerts;
  final VoidCallback onOpenEmergencyChecklist;
  final VoidCallback onOpenFloorWiseEvacuation;
  final VoidCallback onOpenAccessibilitySupport;
  final VoidCallback onOpenResponsibilityAssignment;
  final VoidCallback onOpenSafetyMap;
  final VoidCallback onOpenFloorDetails;
  final VoidCallback onOpenExitRoutes;
  final VoidCallback onOpenEmergencyExits;
  final VoidCallback onOpenRouteNavigation;
  final VoidCallback onOpenAssemblyPoints;
  final VoidCallback onOpenEmergencyContacts;
  final VoidCallback onOpenResponsiblePersons;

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
            'Home',
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          _HomeAction(
            icon: Icons.menu_book_outlined,
            title: 'Emergency Guide',
            subtitle: 'Core steps for safe evacuation',
            onTap: onOpenGuide,
          ),
          _HomeAction(
            icon: Icons.list_alt_outlined,
            title: 'Emergency Instructions',
            subtitle: 'Fire, earthquake, and other emergencies',
            onTap: onOpenEmergencyInstructions,
          ),
          _HomeAction(
            icon: Icons.local_fire_department_outlined,
            title: 'Fire Evacuation',
            subtitle: 'Safe exits, stairs, and assembly locations',
            onTap: onOpenFireEvacuation,
          ),
          _HomeAction(
            icon: Icons.landscape_outlined,
            title: 'Earthquake Safety',
            subtitle: 'Protect yourself, then evacuate when safe',
            onTap: onOpenEarthquakeSafety,
          ),
          _HomeAction(
            icon: Icons.campaign_outlined,
            title: 'Emergency Alerts',
            subtitle: 'Official building announcements',
            onTap: onOpenEmergencyAlerts,
          ),
          _HomeAction(
            icon: Icons.checklist_rtl,
            title: 'Evacuation Checklist',
            subtitle: 'Mark completed evacuation safety steps',
            onTap: onOpenEmergencyChecklist,
          ),
          _HomeAction(
            icon: Icons.domain_outlined,
            title: 'Floor-wise Evacuation',
            subtitle: 'Approved routes and exits for every floor',
            onTap: onOpenFloorWiseEvacuation,
          ),
          _HomeAction(
            icon: Icons.accessible,
            title: 'Accessibility Support',
            subtitle: 'Assistance for disabilities and elderly residents',
            onTap: onOpenAccessibilitySupport,
          ),
          _HomeAction(
            icon: Icons.admin_panel_settings_outlined,
            title: 'Emergency Role Assignment',
            subtitle: 'Authorized administrator responsibility assignment',
            onTap: onOpenResponsibilityAssignment,
          ),
          _HomeAction(
            icon: Icons.map_outlined,
            title: 'Safety Map',
            subtitle: 'Verified exits, stairs, equipment, and assembly',
            onTap: onOpenSafetyMap,
          ),
          _HomeAction(
            icon: Icons.layers_outlined,
            title: 'Floor Details',
            subtitle: '$currentFloor • $numberOfFloors floors',
            onTap: onOpenFloorDetails,
          ),
          _HomeAction(
            icon: Icons.route_outlined,
            title: 'Exit Route',
            subtitle: 'Verified route from your selected floor',
            onTap: onOpenExitRoutes,
          ),
          _HomeAction(
            icon: Icons.exit_to_app,
            title: 'Emergency Exits',
            subtitle: 'Available exits for your selected floor',
            onTap: onOpenEmergencyExits,
          ),
          _HomeAction(
            icon: Icons.navigation_outlined,
            title: 'Route Navigation',
            subtitle: 'Select current location and view approved route',
            onTap: onOpenRouteNavigation,
          ),
          _HomeAction(
            icon: Icons.place_outlined,
            title: 'Assembly Points',
            subtitle: assemblyPoint,
            onTap: onOpenAssemblyPoints,
          ),
          _HomeAction(
            icon: Icons.contact_phone_outlined,
            title: 'Emergency Contacts',
            subtitle: 'Emergency services and building contacts',
            onTap: onOpenEmergencyContacts,
          ),
          _HomeAction(
            icon: Icons.badge_outlined,
            title: 'Responsible Persons',
            subtitle: 'Emergency personnel roles and contacts',
            onTap: onOpenResponsiblePersons,
          ),
          const SizedBox(height: 14),
          Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.apartment)),
              title: Text(buildingName),
              subtitle: Text('$address • $buildingInformation'),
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

class _HomeAction extends StatelessWidget {
  const _HomeAction({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(child: Icon(icon)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
