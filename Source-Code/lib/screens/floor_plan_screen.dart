import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

class FloorPlanScreen extends StatefulWidget {
  const FloorPlanScreen({super.key, required this.floor});

  final String floor;

  @override
  State<FloorPlanScreen> createState() => _FloorPlanScreenState();
}

class _FloorPlanScreenState extends State<FloorPlanScreen> {
  String _selectedLocation = 'Corridor';

  static final _locations = <_MapLocation>[
    _MapLocation('Room 101', Rect.fromLTWH(.08, .10, .30, .22), Colors.blue),
    _MapLocation('Room 102', Rect.fromLTWH(.62, .10, .30, .22), Colors.blue),
    _MapLocation('Room 103', Rect.fromLTWH(.08, .48, .30, .22), Colors.blue),
    _MapLocation('Room 104', Rect.fromLTWH(.62, .48, .30, .22), Colors.blue),
    _MapLocation('Corridor', Rect.fromLTWH(.43, .08, .14, .68), Colors.grey),
    _MapLocation(
      'North Staircase',
      Rect.fromLTWH(.43, .78, .14, .14),
      Colors.orange,
    ),
    _MapLocation(
      'South Staircase',
      Rect.fromLTWH(.43, .00, .14, .06),
      Colors.orange,
    ),
    _MapLocation(
      'East Emergency Exit',
      Rect.fromLTWH(.92, .38, .08, .16),
      Colors.red,
    ),
    _MapLocation(
      'Assembly Point',
      Rect.fromLTWH(.42, .92, .16, .07),
      Colors.purple,
    ),
    _MapLocation(
      'West Emergency Exit',
      Rect.fromLTWH(.00, .38, .08, .16),
      Colors.red,
    ),
    _MapLocation(
      'Fire Extinguisher',
      Rect.fromLTWH(.36, .35, .05, .07),
      Colors.green,
    ),
    _MapLocation('AED', Rect.fromLTWH(.59, .35, .05, .07), Colors.green),
    _MapLocation('First Aid', Rect.fromLTWH(.36, .73, .05, .07), Colors.green),
  ];

  String _description(String location) {
    switch (location) {
      case 'Corridor':
        return 'Main corridor. Move calmly toward the nearest staircase or emergency exit.';
      case 'North Staircase':
      case 'South Staircase':
        return 'Staircase. Use stairs during evacuation; never use elevators.';
      case 'East Emergency Exit':
      case 'West Emergency Exit':
        return 'Emergency exit. Use only if the route is clear and safe.';
      case 'Assembly Point':
        return 'Outdoor assembly point. Move away from the building and check in.';
      case 'Fire Extinguisher':
      case 'AED':
      case 'First Aid':
        return 'Safety location. Use only if trained and the area is safe.';
      default:
        return 'Room. Leave belongings and move to the corridor toward a safe exit.';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${widget.floor} Floor Plan')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Tap a room, corridor, staircase, exit, or safety location.',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              final height = width / .68;
              return SizedBox(
                width: width,
                height: height,
                child: GestureDetector(
                  onTapUp: (details) {
                    final normalized = Offset(
                      details.localPosition.dx / width,
                      details.localPosition.dy / height,
                    );
                    for (final location in _locations) {
                      if (location.rect.contains(normalized)) {
                        setState(() => _selectedLocation = location.name);
                        return;
                      }
                    }
                  },
                  child: CustomPaint(
                    painter: _FloorPlanPainter(_locations),
                    size: Size(width, height),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 14),
          Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.info_outline)),
              title: Text(
                _selectedLocation,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Text(_description(_selectedLocation)),
            ),
          ),
          const SizedBox(height: 8),
          const Wrap(
            spacing: 10,
            runSpacing: 8,
            children: [
              _Legend(color: Colors.blue, label: 'Rooms'),
              _Legend(color: Colors.grey, label: 'Corridor'),
              _Legend(color: Colors.orange, label: 'Stairs'),
              _Legend(color: Colors.red, label: 'Exits'),
              _Legend(color: Colors.green, label: 'Safety'),
              _Legend(color: Colors.purple, label: 'Assembly'),
            ],
          ),
        ],
      ),
    );
  }
}

class _MapLocation {
  const _MapLocation(this.name, this.rect, this.color);
  final String name;
  final Rect rect;
  final Color color;
}

class _FloorPlanPainter extends CustomPainter {
  _FloorPlanPainter(this.locations);
  final List<_MapLocation> locations;

  @override
  void paint(Canvas canvas, Size size) {
    final background = Paint()..color = const Color(0xFFF6F4EF);
    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(18)),
      background,
    );

    for (final location in locations) {
      final rect = Rect.fromLTRB(
        location.rect.left * size.width,
        location.rect.top * size.height,
        location.rect.right * size.width,
        location.rect.bottom * size.height,
      );
      final paint = Paint()
        ..color = location.color.withValues(alpha: .16)
        ..style = PaintingStyle.fill;
      canvas.drawRect(rect, paint);
      canvas.drawRect(
        rect,
        Paint()
          ..color = location.color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
      final text = TextPainter(
        text: TextSpan(
          text: location.name,
          style: TextStyle(
            color: location.color.withValues(alpha: .9),
            fontSize: math.max(8, size.width / 35),
            fontWeight: FontWeight.w700,
          ),
        ),
        textAlign: TextAlign.center,
        textDirection: TextDirection.ltr,
      )..layout(maxWidth: rect.width - 4);
      text.paint(
        canvas,
        Offset(
          rect.left + (rect.width - text.width) / 2,
          rect.top + (rect.height - text.height) / 2,
        ),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _Legend extends StatelessWidget {
  const _Legend({required this.color, required this.label});
  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 12, height: 12, color: color),
        const SizedBox(width: 5),
        Text(label),
      ],
    );
  }
}
