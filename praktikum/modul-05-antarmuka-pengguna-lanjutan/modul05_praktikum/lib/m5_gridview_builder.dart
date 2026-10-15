import 'package:flutter/material.dart';

class M5GridviewBuilder extends StatelessWidget {
  const M5GridviewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    List items = ['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H'];

    return GridView.builder(
  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
    maxCrossAxisExtent: 100, // Parameter ini sekarang valid
    mainAxisSpacing: 10,
    crossAxisSpacing: 10, // Tambahan agar jarak antar kolom juga rapi
  ),
  itemCount: items.length,
  itemBuilder: (context, index) {
    return Container(
      color: Colors.green[100 * ((index % 8))],
      child: Center(child: Text("${items[index]}")),
    );
  },
);
  }
}