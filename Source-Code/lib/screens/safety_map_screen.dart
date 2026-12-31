import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

class SafetyMapScreen extends StatefulWidget {
  const SafetyMapScreen({super.key});

  @override
  State<SafetyMapScreen> createState() => _SafetyMapScreenState();
}

class _SafetyMapScreenState extends State<SafetyMapScreen> {
  String _selected = 'Primary Exit E1';

  static final _locations = <_SafetyLocation>[
    _SafetyLocation(
      'Primary Exit E1',
      Rect.fromLTWH(.02, .38, .11, .18),
      Colors.red,
      Icons.exit_to_app,
    ),
    _SafetyLocation(
      'Secondary Exit E2',
      Rect.fromLTWH(.87, .38, .11, .18),
      Colors.red,
      Icons.exit_to_app,
    ),
    _SafetyLocation(
      'North Staircase',
      Rect.fromLTWH(.43, .78, .14, .14),
      Colors.orange,
      Icons.stairs,
    ),
    _SafetyLocation(
      'South Staircase',
      Rect.fromLTWH(.43, .01, .14, .10),
      Colors.orange,
      Icons.stairs,
    ),
    _SafetyLocation(
      'Fire Extinguisher',
      Rect.fromLTWH(.35, .35, .06, .08),
      Colors.green,
      Icons.fire_extinguisher,
    ),
    _SafetyLocation(
      'AED',
      Rect.fromLTWH(.59, .35, .06, .08),
      Colors.green,
      Icons.medical_services,
    ),
    _SafetyLocation(
      'First Aid',
      Rect.fromLTWH(.35, .70, .06, .08),
      Colors.green,
      Icons.medical_information,
    ),
    _SafetyLocation(
      'Primary Assembly',
      Rect.fromLTWH(.39, .92, .22, .07),
      Colors.purple,
      Icons.groups,
    ),
  ];

  String _description(String location) {
    switch (location) {
      case 'Primary Exit E1':
      case 'Secondary Exit E2':
        return 'Verified emergency exit. Use only if the route is clear and safe.';
      case 'North Staircase':
      case 'South Staircase':
        return 'Verified staircase. Use stairs, never elevators, during evacuation.';
      case 'Fire Extinguisher':
        return 'Emergency equipment. Use only if trained and the fire is small.';
      case 'AED':
        return 'Automated external defibrillator. Use only with training or responder instruction.';
      case 'First Aid':
        return 'First-aid location. Provide care only within your training.';
      case 'Primary Assembly':
        return 'Designated outdoor assembly location. Stay away from the building and check in.';
      default:
        return 'Verified safety location.';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Safety Map')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Tap a verified exit, staircase, equipment, or assembly point.',
            style: TextStyle(fontSize: 16),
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
                        setState(() => _selected = location.name);
                        return;
                      }
                    }
                  },
                  child: CustomPaint(
                    painter: _SafetyMapPainter(_locations),
                    size: Size(width, height),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 14),
          Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.verified)),
              title: Text(
                _selected,
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
              subtitle: Text(_description(_selected)),
            ),
          ),
          const SizedBox(height: 8),
          const Wrap(
            spacing: 10,
            runSpacing: 8,
            children: [
              _Legend(color: Colors.red, label: 'Exits'),
              _Legend(color: Colors.orange, label: 'Stairs'),
              _Legend(color: Colors.green, label: 'Equipment'),
              _Legend(color: Colors.purple, label: 'Assembly'),
            ],
          ),
        ],
      ),
    );
  }
}

class _SafetyLocation {
  const _SafetyLocation(this.name, this.rect, this.color, this.icon);
  final String name;
  final Rect rect;
  final Color color;
  final IconData icon;
}

class _SafetyMapPainter extends CustomPainter {
  _SafetyMapPainter(this.locations);
  final List<_SafetyLocation> locations;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(18)),
      Paint()..color = const Color(0xFFF6F4EF),
    );
    canvas.drawRect(
      Rect.fromLTWH(
        .39 * size.width,
        .10 * size.height,
        .22 * size.width,
        .70 * size.height,
      ),
      Paint()
        ..color = Colors.grey.withValues(alpha: .18)
        ..style = PaintingStyle.fill,
    );
    for (final location in locations) {
      final rect = Rect.fromLTRB(
        location.rect.left * size.width,
        location.rect.top * size.height,
        location.rect.right * size.width,
        location.rect.bottom * size.height,
      );
      canvas.drawRect(
        rect,
        Paint()..color = location.color.withValues(alpha: .18),
      );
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
            color: location.color,
            fontSize: math.max(8, size.width / 40),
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
