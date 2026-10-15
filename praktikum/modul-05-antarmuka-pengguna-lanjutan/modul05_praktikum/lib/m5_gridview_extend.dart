import 'package:flutter/material.dart';

class M5GridviewExtend extends StatelessWidget {
  const M5GridviewExtend({super.key});

  @override
  Widget build(BuildContext context) {
    List items = ['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H'];

    return GridView.extent( // Perbaikan: Ganti 'extend' menjadi 'extent'
      maxCrossAxisExtent: 200,
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      children: [
        for (int i = 0; i < items.length; i++)
          Container(
            color: Colors.orange[100 * ((i % 8))],
            child: Text("${items[i]}"),
          ) // Container
      ],
    ); 
  }
}