import 'package:flutter/material.dart';
import 'package:modul05_praktikum/m5_gridview_builder.dart';
import 'package:modul05_praktikum/m5_gridview_count.dart';
import 'package:modul05_praktikum/m5_gridview_extend.dart';
import 'package:modul05_praktikum/m5_listview.dart';
import 'package:modul05_praktikum/m5_listview_builder.dart';
import 'package:modul05_praktikum/m5_listview_separated.dart';
import 'package:modul05_praktikum/m5_expanded.dart';
import 'package:modul05_praktikum/m5_single_child_scroll.dart';
import 'package:modul05_praktikum/m5_custom_scroll.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return const MaterialApp(
      home: Scaffold(
        body: SafeArea(
          child: const M5CustomScroll(), 
        ),
      ),
    );
  }
}