import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_overlay_window/flutter_overlay_window.dart';

void overlayMain() {
  runApp(const OverlayApp());
}

class OverlayApp extends StatelessWidget {
  const OverlayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: OverlayPanel(),
    );
  }
}

class OverlayPanel extends StatefulWidget {
  const OverlayPanel({super.key});

  @override
  State<OverlayPanel> createState() => _OverlayPanelState();
}

class _OverlayPanelState extends State<OverlayPanel> {
  bool aimbot = false;
  bool headshot = true;
  bool esp = false;
  bool speed = false;

  Timer? _tick;
  int _speedMs = 80;

  @override
  void initState() {
    super.initState();
    _tick = Timer.periodic(const Duration(milliseconds: 500), (_) {});
  }

  @override
  void dispose() {
    _tick?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: IgnorePointer(
            child: CustomPaint(
              painter: _OverlayPainter(esp: esp, aimbot: aimbot),
            ),
          ),
        ),
        Positioned(
          left: 16,
          top: 80,
          child: Material(
            color: Colors.black87,
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'AIM LOCK PALA',
                    style: TextStyle(
                      color: Colors.redAccent,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _switch('Auto Headshot', headshot,
                      (v) => setState(() => headshot = v)),
                  _switch('Aimbot', aimbot, (v) => setState(() => aimbot = v)),
                  _switch('ESP Box', esp, (v) => setState(() => esp = v)),
                  _switch('Speed Hack', speed, (v) {
                    setState(() {
                      speed = v;
                      _speedMs = v ? 40 : 80;
                    });
                  }),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () => FlutterOverlayWindow.closeOverlay(),
                    child: const Text('X'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _switch(String label, bool value, ValueChanged<bool> onChanged) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 120,
          child: Text(label,
              style: const TextStyle(color: Colors.white, fontSize: 12)),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeColor: Colors.greenAccent,
        ),
      ],
    );
  }
}

class _OverlayPainter extends CustomPainter {
  final bool esp;
  final bool aimbot;

  _OverlayPainter({required this.esp, required this.aimbot});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final cross = Paint()
      ..color = Colors.greenAccent
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    canvas.drawCircle(center, 40, cross);
    canvas.drawLine(Offset(center.dx - 60, center.dy),
        Offset(center.dx + 60, center.dy), cross);
    canvas.drawLine(Offset(center.dx, center.dy - 60),
        Offset(center.dx, center.dy + 60), cross);

    if (esp) {
      final box = Rect.fromCenter(
          center: center, width: 80, height: 160);
      canvas.drawRect(box, cross);
      final head = Paint()..color = Colors.redAccent;
      canvas.drawCircle(Offset(center.dx, box.top + 20), 10, head);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
