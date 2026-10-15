import 'package:flutter/material.dart';

class M5SingleChildScrollView extends StatelessWidget {
  const M5SingleChildScrollView({super.key}); 

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            height: 200,
            color: Colors.purple[300],
            child: const Text("Entry A"),
          ),
          Container(
            height: 200,
            color: Colors.purple[400],
            child: const Text("Entry B"),
          ),
          Container(
            height: 200,
            color: Colors.purple[500],
            child: const Text("Entry C"),
          ),
        ],
      ),
    );
  }
}