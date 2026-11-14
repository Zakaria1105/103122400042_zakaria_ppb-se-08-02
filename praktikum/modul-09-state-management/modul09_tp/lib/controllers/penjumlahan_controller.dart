import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/penjumlahan.dart';

class PenjumlahanController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController angka1Controller = TextEditingController();
  final TextEditingController angka2Controller = TextEditingController();

  final Rxn<Penjumlahan> dataPenjumlahan = Rxn<Penjumlahan>();
  final RxInt jumlahPerhitungan = 0.obs;

  num _parseAngka(String text) {
    final String clean = text.trim();
    return int.tryParse(clean) ?? double.parse(clean);
  }

  void hitungPenjumlahan() {
    if (formKey.currentState!.validate()) {
      final num a1 = _parseAngka(angka1Controller.text);
      final num a2 = _parseAngka(angka2Controller.text);
      final num total = a1 + a2;

      dataPenjumlahan.value = Penjumlahan(
        angka1: a1,
        angka2: a2,
        hasil: total,
      );

      jumlahPerhitungan.value++;

      Get.snackbar(
        'Berhasil',
        'Proses penjumlahan berhasil dilakukan ($a1 + $a2 = $total)',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.shade100,
        colorText: Colors.green.shade900,
        margin: const EdgeInsets.all(12),
      );
    }
  }

  @override
  void onClose() {
    angka1Controller.dispose();
    angka2Controller.dispose();
    super.onClose();
  }
}