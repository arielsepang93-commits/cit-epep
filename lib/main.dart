import 'package:flutter/material.dart';
import 'package:flutter_overlay_window/flutter_overlay_window.dart';
import 'package:permission_handler/permission_handler.dart';
import 'overlay.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const AimLockApp());
}

class AimLockApp extends StatelessWidget {
  const AimLockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AIM LOCK PALA',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(useMaterial3: true),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _running = false;

  Future<void> _start() async {
    if (!await FlutterOverlayWindow.isPermissionGranted()) {
      await FlutterOverlayWindow.requestPermission();
      return;
    }
    await FlutterOverlayWindow.showOverlay(
      height: WindowSize.matchParent,
      width: WindowSize.matchParent,
      alignment: OverlayAlignment.topLeft,
      flag: OverlayFlag.defaultFlag,
      overlayTitle: 'AIM LOCK PALA',
      overlayDescription: 'Overlay aktif',
      enableDrag: false,
      positionGravity: PositionGravity.none,
      entryPoint: overlayMain,
    );
    setState(() => _running = true);
  }

  Future<void> _stop() async {
    await FlutterOverlayWindow.closeOverlay();
    setState(() => _running = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AIM LOCK PALA')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('AIM LOCK PALA',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            const Text(
              'Fitur:\n'
              '• Auto Headshot (aim badan → kepala)\n'
              '• Aim Lock\n'
              '• Speed Hack\n'
              '• ESP Box',
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _running ? _stop : _start,
              child: Text(_running ? 'STOP OVERLAY' : 'START OVERLAY'),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () => openAppSettings(),
              child: const Text('IZIN OVERLAY'),
            ),
          ],
        ),
      ),
    );
  }
}
