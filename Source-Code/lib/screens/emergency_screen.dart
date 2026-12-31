import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class EmergencyScreen extends StatefulWidget {
  const EmergencyScreen({
    super.key,
    required this.buildingName,
    required this.currentFloor,
    required this.assemblyPoint,
    required this.onComplete,
  });

  final String buildingName;
  final String currentFloor;
  final String assemblyPoint;
  final Future<void> Function(String) onComplete;

  @override
  State<EmergencyScreen> createState() => _EmergencyScreenState();
}

class _EmergencyScreenState extends State<EmergencyScreen> {
  final Set<int> _done = {};
  late final Stopwatch _stopwatch;
  late final Timer _timer;
  Duration _elapsed = Duration.zero;

  @override
  void initState() {
    super.initState();
    _stopwatch = Stopwatch()..start();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => _elapsed = _stopwatch.elapsed);
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final steps = [
      (
        'Stay calm and leave now',
        'Do not stop to collect belongings. Move away from fire, smoke, and damaged areas.',
      ),
      (
        'Find the nearest safe exit',
        'Use marked exits. If smoke or heat blocks a route, turn back and use another exit.',
      ),
      (
        'Use stairs',
        'Never use elevators during fire or evacuation alerts. Keep right and let responders pass.',
      ),
      (
        'Move to the assembly point',
        'Proceed to ${widget.assemblyPoint}. Stay away from roads, windows, and the building.',
      ),
      (
        'Check in and report',
        'Tell your group or responder if anyone is missing. Do not re-enter until officials say it is safe.',
      ),
    ];
    final minutes = _elapsed.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = _elapsed.inSeconds.remainder(60).toString().padLeft(2, '0');

    return Scaffold(
      backgroundColor: const Color(0xFFB82020),
      appBar: AppBar(
        backgroundColor: const Color(0xFFB82020),
        foregroundColor: Colors.white,
        title: const Text('Emergency evacuation'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'EVACUATION IN PROGRESS',
                    style: TextStyle(
                      color: Color(0xFFB82020),
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    widget.buildingName,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text('${widget.currentFloor} • Time $minutes:$seconds'),
                ],
              ),
            ),
            const SizedBox(height: 14),
            FilledButton.icon(
              onPressed: () async {
                final launched = await launchUrl(
                  Uri.parse('tel:112'),
                  mode: LaunchMode.externalApplication,
                );
                if (!launched && context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Could not open the phone dialer'),
                    ),
                  );
                }
              },
              style: FilledButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFFB82020),
              ),
              icon: const Icon(Icons.phone),
              label: const Text('Call emergency services (112)'),
            ),
            const SizedBox(height: 14),
            for (var i = 0; i < steps.length; i++)
              Card(
                child: CheckboxListTile(
                  value: _done.contains(i),
                  onChanged: (value) => setState(
                    () => value == true ? _done.add(i) : _done.remove(i),
                  ),
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(
                    '${i + 1}. ${steps[i].$1}',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(steps[i].$2),
                  ),
                ),
              ),
            const SizedBox(height: 8),
            FilledButton.icon(
              onPressed: _done.length == steps.length
                  ? () async {
                      await widget.onComplete('Completed all evacuation steps');
                      if (!context.mounted) return;
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Evacuation recorded')),
                      );
                    }
                  : null,
              style: FilledButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFFB82020),
              ),
              icon: const Icon(Icons.check_circle),
              label: const Text('I reached the assembly point'),
            ),
          ],
        ),
      ),
    );
  }
}
