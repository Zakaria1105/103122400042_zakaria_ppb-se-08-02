import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

late List<CameraDescription> _cameras;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  _cameras = await availableCameras();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TP Modul 10 - Switch Camera',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: const SwitchCameraPage(),
    );
  }
}

class SwitchCameraPage extends StatefulWidget {
  const SwitchCameraPage({super.key});

  @override
  State<SwitchCameraPage> createState() => _SwitchCameraPageState();
}

class _SwitchCameraPageState extends State<SwitchCameraPage> {
  CameraController? _controller;
  int _selectedCameraIndex = 0;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    if (_cameras.isNotEmpty) {
      _initCamera(_selectedCameraIndex);
    }
  }

  Future<void> _initCamera(int cameraIndex) async {
    setState(() => _isInitialized = false);

    final oldController = _controller;
    if (oldController != null) {
      await oldController.dispose();
    }

    final newController = CameraController(
      _cameras[cameraIndex],
      ResolutionPreset.medium,
      enableAudio: false,
    );

    _controller = newController;

    try {
      await newController.initialize();
      if (!mounted) return;
      setState(() => _isInitialized = true);
    } catch (e) {
      debugPrint('Error inisialisasi kamera: $e');
    }
  }

  Future<void> _switchCamera() async {
    if (_cameras.length < 2) return;
    _selectedCameraIndex = (_selectedCameraIndex + 1) % _cameras.length;
    await _initCamera(_selectedCameraIndex);
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TP Modul 10 - Switch Camera')),
      body: _cameras.isEmpty
          ? const Center(child: Text('Kamera tidak ditemukan pada perangkat.'))
          : !_isInitialized || _controller == null
              ? const Center(child: CircularProgressIndicator())
              : Stack(
                  fit: StackFit.expand,
                  children: [
                    CameraPreview(_controller!),
                    Positioned(
                      bottom: 24,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: FloatingActionButton.extended(
                          onPressed: _switchCamera,
                          icon: const Icon(Icons.cameraswitch),
                          label: const Text('Switch Camera'),
                        ),
                      ),
                    ),
                  ],
                ),
    );
  }
}
