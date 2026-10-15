import 'package:flutter/material.dart';

class M5Listview extends StatelessWidget {
  const M5Listview({super.key}); 

  @override
  Widget build(BuildContext context) {
    return ListView(
      scrollDirection: Axis.horizontal,
      children: [
        Container(
          color: Colors.grey[600],
          width: 200,
          child: const Text("Entry A"),
        ),
        Container(
          color: Colors.grey[500],
          width: 200,
          child: const Text("Entry B"),
        ),
        Container(
          color: Colors.grey[400],
          width: 200,
          child: const Text("Entry C"),
        ),
      ],
    );
  }
}