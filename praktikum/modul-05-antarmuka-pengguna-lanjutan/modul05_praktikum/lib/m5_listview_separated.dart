import 'package:flutter/material.dart';

class M5ListViewSeparated extends StatelessWidget {
  const M5ListViewSeparated({super.key});

  @override
  Widget build(BuildContext context) {
    List items = ['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H'];

    return ListView.separated(
      itemCount: items.length,
      itemBuilder: (context, index) {
        return Container(
          color: Colors.grey[100 * ((index % 8) + 1)],
          width: 200,
          child: Text("Entry ${items[index]}"),
        );
      },
      separatorBuilder: (context, index) {
        return Divider();
      },
    ); 
  }
}