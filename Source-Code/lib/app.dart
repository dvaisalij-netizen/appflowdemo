import 'package:material_ui/material_ui.dart';

import 'package:shared_preferences/shared_preferences.dart';

import 'screens/building_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/emergency_screen.dart';
import 'screens/emergency_contacts_screen.dart';
import 'screens/emergency_instructions_screen.dart';
import 'screens/emergency_exits_screen.dart';
import 'screens/floor_plan_screen.dart';
import 'screens/floor_selection_screen.dart';
import 'screens/guide_screen.dart';
import 'screens/history_screen.dart';
import 'screens/fire_evacuation_screen.dart';
import 'screens/earthquake_safety_screen.dart';
import 'screens/emergency_alerts_screen.dart';
import 'screens/accessibility_support_screen.dart';
import 'screens/emergency_checklist_screen.dart';
import 'screens/floor_wise_evacuation_screen.dart';
import 'screens/responsibility_assignment_screen.dart';
import 'screens/safety_map_screen.dart';
import 'screens/responsible_persons_screen.dart';
import 'screens/route_navigation_screen.dart';
import 'screens/exit_routes_screen.dart';
import 'screens/assembly_points_screen.dart';
import 'theme/app_theme.dart';

class EvacuationFlowApp extends StatefulWidget {
  const EvacuationFlowApp({super.key});

  @override
  State<EvacuationFlowApp> createState() => _EvacuationFlowAppState();
}

class _EvacuationFlowAppState extends State<EvacuationFlowApp> {
  final _navigatorKey = GlobalKey<NavigatorState>();
  int _selectedIndex = 0;
  String _buildingName = 'My building';
  String _address = 'Address not set';
  String _numberOfFloors = 'Not set';
  String _buildingInformation = 'No building information added';
  String _currentFloor = 'Ground floor';
  String _assemblyPoint = 'Main parking area';
  List<String> _history = [];

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _buildingName = prefs.getString('building_name') ?? 'My building';
      _address = prefs.getString('building_address') ?? 'Address not set';
      _numberOfFloors = prefs.getString('number_of_floors') ?? 'Not set';
      _buildingInformation =
          prefs.getString('building_information') ??
          'No building information added';
      _currentFloor = prefs.getString('current_floor') ?? 'Ground floor';
      _assemblyPoint = prefs.getString('assembly_point') ?? 'Main parking area';
      _history = prefs.getStringList('evacuation_history') ?? [];
    });
  }

  Future<void> _saveProfile(
    String name,
    String address,
    String floors,
    String information,
    String floor,
    String assembly,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('building_name', name);
    await prefs.setString('building_address', address);
    await prefs.setString('number_of_floors', floors);
    await prefs.setString('building_information', information);
    await prefs.setString('current_floor', floor);
    await prefs.setString('assembly_point', assembly);
    if (!mounted) return;
    setState(() {
      _buildingName = name;
      _address = address;
      _numberOfFloors = floors;
      _buildingInformation = information;
      _currentFloor = floor;
      _assemblyPoint = assembly;
    });
  }

  Future<void> _setCurrentFloor(String floor) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('current_floor', floor);
    if (!mounted) return;
    setState(() => _currentFloor = floor);
  }

  Future<void> _recordEvacuation(String result) async {
    final prefs = await SharedPreferences.getInstance();
    final entry =
        '${DateTime.now().toIso8601String()}|$result|$_buildingName|$_currentFloor';
    final updated = [entry, ..._history].take(20).toList();
    await prefs.setStringList('evacuation_history', updated);
    if (!mounted) return;
    setState(() => _history = updated);
  }

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      DashboardScreen(
        buildingName: _buildingName,
        address: _address,
        numberOfFloors: _numberOfFloors,
        buildingInformation: _buildingInformation,
        currentFloor: _currentFloor,
        assemblyPoint: _assemblyPoint,
        onStartEvacuation: _openEmergency,
        onEditBuilding: () => setState(() => _selectedIndex = 1),
        onOpenGuide: () => _pushScreen(const GuideScreen()),
        onOpenEmergencyInstructions: () =>
            _pushScreen(const EmergencyInstructionsScreen()),
        onOpenFireEvacuation: () => _pushScreen(const FireEvacuationScreen()),
        onOpenEarthquakeSafety: () =>
            _pushScreen(const EarthquakeSafetyScreen()),
        onOpenEmergencyAlerts: () => _pushScreen(const EmergencyAlertsScreen()),
        onOpenEmergencyChecklist: () =>
            _pushScreen(const EmergencyChecklistScreen()),
        onOpenFloorWiseEvacuation: () => _pushScreen(
          FloorWiseEvacuationScreen(numberOfFloors: _numberOfFloors),
        ),
        onOpenAccessibilitySupport: () =>
            _pushScreen(const AccessibilitySupportScreen()),
        onOpenResponsibilityAssignment: () =>
            _pushScreen(const ResponsibilityAssignmentScreen()),
        onOpenSafetyMap: () => _pushScreen(const SafetyMapScreen()),
        onOpenFloorDetails: () => _pushScreen(
          FloorSelectionScreen(
            numberOfFloors: _numberOfFloors,
            currentFloor: _currentFloor,
            onSelectFloor: _setCurrentFloor,
            onOpenFloorPlan: (floor) =>
                _pushScreen(FloorPlanScreen(floor: floor)),
          ),
        ),
        onOpenExitRoutes: () =>
            _pushScreen(ExitRoutesScreen(currentFloor: _currentFloor)),
        onOpenEmergencyExits: () =>
            _pushScreen(EmergencyExitsScreen(currentFloor: _currentFloor)),
        onOpenRouteNavigation: () =>
            _pushScreen(RouteNavigationScreen(currentFloor: _currentFloor)),
        onOpenResponsiblePersons: () =>
            _pushScreen(const ResponsiblePersonsScreen()),
        onOpenAssemblyPoints: () =>
            _pushScreen(AssemblyPointsScreen(assemblyPoint: _assemblyPoint)),
        onOpenEmergencyContacts: () =>
            _pushScreen(const EmergencyContactsScreen()),
      ),
      BuildingScreen(
        buildingName: _buildingName,
        address: _address,
        numberOfFloors: _numberOfFloors,
        buildingInformation: _buildingInformation,
        currentFloor: _currentFloor,
        assemblyPoint: _assemblyPoint,
        onSave: _saveProfile,
      ),
      const GuideScreen(),
      HistoryScreen(entries: _history),
    ];

    return MaterialApp(
      navigatorKey: _navigatorKey,
      title: 'Evacuationflow',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: Scaffold(
        body: IndexedStack(index: _selectedIndex, children: destinations),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) =>
              setState(() => _selectedIndex = index),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.apartment_outlined),
              selectedIcon: Icon(Icons.apartment),
              label: 'Building',
            ),
            NavigationDestination(
              icon: Icon(Icons.shield_outlined),
              selectedIcon: Icon(Icons.shield),
              label: 'Safety',
            ),
            NavigationDestination(
              icon: Icon(Icons.history_outlined),
              selectedIcon: Icon(Icons.history),
              label: 'History',
            ),
          ],
        ),
      ),
    );
  }

  void _openEmergency() {
    _navigatorKey.currentState?.push(
      MaterialPageRoute<void>(
        builder: (_) => EmergencyScreen(
          buildingName: _buildingName,
          currentFloor: _currentFloor,
          assemblyPoint: _assemblyPoint,
          onComplete: _recordEvacuation,
        ),
      ),
    );
  }

  void _pushScreen(Widget screen) {
    _navigatorKey.currentState?.push(
      MaterialPageRoute<void>(builder: (_) => screen),
    );
  }
}
