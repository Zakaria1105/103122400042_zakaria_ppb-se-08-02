import 'package:flutter/material.dart';

class M5SpacerExample extends StatelessWidget {
  const M5SpacerExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          color: Colors.red,
          height: 100,
          width: 80, 
          child: const Center(child: Icon(Icons.star)),
        ),
        
        const Spacer(), 
        
        Container(
          color: Colors.green,
          height: 100,
          width: 80,
          child: const Center(child: Icon(Icons.favorite)),
        ),
        
        const Spacer(flex: 2), 
        
        Container(
          color: Colors.blue,
          height: 100,
          width: 80,
          child: const Center(child: Icon(Icons.info)),
        ),
      ],
    );
  }
}