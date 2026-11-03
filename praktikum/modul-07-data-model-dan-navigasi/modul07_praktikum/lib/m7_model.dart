import 'package:flutter/material.dart';

class Mahasiswa {
  final String nama, nim;
  final int umur;

  const Mahasiswa({required this.nama, required this.nim, required this.umur});

  factory Mahasiswa.fromJson(Map<String, dynamic> json){
    return Mahasiswa(
      nama: json["nama"], 
      nim: json["nim"], 
      umur: int.parse(json["umur"].toString()));
  }
  
  Map<String, dynamic> toJson() {
    return {
      "nama": nama, 
      "nim": nim, 
      "umur": umur
    };
  }
}

class M7model extends StatelessWidget {
  const M7model({super.key});

  @override
  Widget build(BuildContext context) {
    Mahasiswa dataMahasiswa = Mahasiswa(
      nama : "zakaria",
      nim : "103122400042",
      umur : 21,
    );
    
    print(dataMahasiswa.nama);
    
    Map<String, dynamic> dataJson = {
      "nama": "zakaria", 
      "nim": "103122400042", 
      "umur": "21",
      };
    
    Mahasiswa dataFromJson = Mahasiswa.fromJson(dataJson);
    
    print(dataFromJson);

    Map<String, dynamic> dataToJson = dataFromJson.toJson();
    print(dataToJson);
    
    return const Placeholder();
  }
}