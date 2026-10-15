import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Scaffold( 
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: const Text('Home Page'),
        ),
        body: Center( 
          child: Column(
            children: [
              Row(
                children: const [
                  Icon(Icons.home, size: 50),
                  Icon(Icons.home, size: 50),
                ],
              ),
              Row(
                children: const [
                  Icon(Icons.home, size: 50),
                  Icon(Icons.home, size: 50),
                ],
              ),
              Row(
                children: const [
                  Icon(Icons.home, size: 50),
                  Icon(Icons.home, size: 50),
                ],
              )
            ],
          ), 
        ), 
      ), 
    );
  }
}