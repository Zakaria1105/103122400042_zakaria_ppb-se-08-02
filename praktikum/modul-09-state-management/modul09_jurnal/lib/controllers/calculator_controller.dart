import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/calculation_model.dart';

class CalculatorController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController angka1Controller = TextEditingController();
  final TextEditingController angka2Controller = TextEditingController();

  final RxList<CalculationModel> riwayatList = <CalculationModel>[].obs;
  final Rxn<CalculationModel> selectedRiwayat = Rxn<CalculationModel>();

  void hitung(String op) {
    if (!formKey.currentState!.validate()) return;

    final double angka1 = double.parse(angka1Controller.text.trim());
    final double angka2 = double.parse(angka2Controller.text.trim());

    if ((op == '÷' || op == '/') && angka2 == 0) {
      Get.closeAllSnackbars();
      Get.snackbar(
        'Gagal',
        'Tidak dapat melakukan pembagian dengan nol',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );
      return;
    }

    double hasil = 0;
    switch (op) {
      case '+':
        hasil = angka1 + angka2;
        break;
      case '-':
        hasil = angka1 - angka2;
        break;
      case '×':
        hasil = angka1 * angka2;
        break;
      case '÷':
        hasil = angka1 / angka2;
        break;
    }

    riwayatList.add(
      CalculationModel(
        angkaPertama: angka1,
        angkaKedua: angka2,
        operasi: op,
        hasil: hasil,
      ),
    );

    Get.closeAllSnackbars();
    Get.snackbar(
      'Berhasil',
      'Perhitungan berhasil dilakukan',
      backgroundColor: Colors.green,
      colorText: Colors.white,
      snackPosition: SnackPosition.TOP,
    );
  }

  void hapusSatuRiwayat(int index) {
    riwayatList.removeAt(index);
    Get.closeAllSnackbars();
    Get.snackbar(
      'Berhasil',
      'Riwayat berhasil dihapus',
      snackPosition: SnackPosition.TOP,
    );
  }

  void hapusSemuaRiwayat() {
    if (riwayatList.isEmpty) return;
    riwayatList.clear();
    Get.closeAllSnackbars();
    Get.snackbar(
      'Berhasil',
      'Seluruh riwayat berhasil dihapus',
      snackPosition: SnackPosition.TOP,
    );
  }

  @override
  void onClose() {
    angka1Controller.dispose();
    angka2Controller.dispose();
    super.onClose();
  }
}