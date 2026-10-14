import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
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
          title: Text('Home Page'),
        ),
       body: ClipRRect(
        borderRadius: BorderRadiusGeometry.all(Radius.circular(40)),
        child: Image.network("https://truckned.nl/wp-content/uploads/2023/10/TN-807472.png"),
       ),
       // body: Image.asset("assets/PPB.jpg")
      ),
    );
  }
}