import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    List items = ['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H'];
    
    return GridView.count(
      crossAxisCount: 2,
      children: [
        for (int i = 0; i < items.length; i++) 
          Container(
            color: Colors.blue[100 * ((i % 8))], 
            child: Text("${items[i]}"),
          )
      ],
    ); 
  }
}