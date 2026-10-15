import 'package:flutter/material.dart';

class M5CustomScroll extends StatelessWidget {
  const M5CustomScroll({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          expandedHeight: 200.0,
          flexibleSpace: FlexibleSpaceBar(
            title: const Text('Custom Scroll View'),
            background: Image.network(
              'https://picsum.photos/800/400',
              fit: BoxFit.cover,
            ),
          ), 
        ), 
        SliverGrid(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
          ),
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              return ListTile(
                title: Text('Item #$index'),
              );
            },
            childCount: 20,
          ),
        ),
        
      ],
    );
  }
}