import 'package:flutter/material.dart';

// 1. Ubah menjadi StatefulWidget dan sesuaikan nama kelasnya
class M6TextField extends StatefulWidget {
  const M6TextField({super.key});

  @override
  State<M6TextField> createState() => _M6TextFieldState();
}

class _M6TextFieldState extends State<M6TextField> {
  String nama = '';

  @override
  Widget build(BuildContext context) {
    TextEditingController controller = TextEditingController();

    
    return Scaffold(body: Column(children: [
      Text (nama),
      TextFormField(
        controller: controller,
      ),
      IconButton(
        onPressed: () => setState(() {
        nama = controller.text;
      }),
      icon: Icon(Icons.upload)
      )
        ]
      )
    ); 
  }
}