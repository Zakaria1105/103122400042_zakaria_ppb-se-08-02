import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import '../services/camera_service.dart';
import 'preview_screen.dart';

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  CameraController? _controller;
  Future<void>? _initializeControllerFuture;

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  void _initCamera() {
    final cameras = CameraService().cameras;
    
    // Cek apakah perangkat memiliki kamera
    if (cameras.isNotEmpty) {
      // Menggunakan kamera belakang (biasanya index pertama di list)
      _controller = CameraController(
        cameras.first,
        ResolutionPreset.high,
        enableAudio: false,
      );

      // Inisialisasi controller
      _initializeControllerFuture = _controller!.initialize().catchError((e) {
        // Error handling jika izin ditolak atau gagal init
        if (e is CameraException) {
          debugPrint('Camera Error: ${e.description}');
        }
      });
    }
  }

  @override
  void dispose() {
    // Melepaskan resource kamera ketika widget dihancurkan
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _takePicture() async {
    if (_controller == null || !_controller!.value.isInitialized) {
      return;
    }

    try {
      await _initializeControllerFuture;

      // Mengambil gambar
      final image = await _controller!.takePicture();

      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => PreviewScreen(imagePath: image.path),
        ),
      );
    } catch (e) {
      print('Gagal mengambil gambar: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gagal mengambil gambar')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Ambil Foto'),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
      ),
      body: _controller == null
          ? const Center(child: Text("Kamera tidak ditemukan", style: TextStyle(color: Colors.white)))
          : FutureBuilder<void>(
              future: _initializeControllerFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.done) {
                  if (snapshot.hasError) {
                    return const Center(
                      child: Text(
                        "Izin kamera ditolak atau terjadi kesalahan",
                        style: TextStyle(color: Colors.white),
                      ),
                    );
                  }
                  return SizedBox(
                    width: double.infinity,
                    height: double.infinity,
                    child: CameraPreview(_controller!),
                  );
                } else {
                  return const Center(child: CircularProgressIndicator(color: Colors.white));
                }
              },
            ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(
        onPressed: _takePicture,
        backgroundColor: Colors.blue,
        shape: const CircleBorder(),
        child: const Icon(Icons.camera, color: Colors.white, size: 32),
      ),
    );
  }
}