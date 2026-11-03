import 'package:flutter/material.dart';
import 'services/camera_service.dart';
import 'screens/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CameraService().initCameras();
  
  runApp(const SimpleCameraApp());
}

class SimpleCameraApp extends StatelessWidget {
  const SimpleCameraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Simple Camera App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        scaffoldBackgroundColor: Colors.grey[50],
      ),
      home: const HomeScreen(), 
    );
  }
}