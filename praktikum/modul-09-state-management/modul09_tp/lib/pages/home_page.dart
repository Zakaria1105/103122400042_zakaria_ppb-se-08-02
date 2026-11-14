import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/penjumlahan_controller.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final PenjumlahanController controller = Get.put(PenjumlahanController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kalkulator Penjumlahan'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: controller.angka1Controller,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Masukkan Angka Pertama',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Angka pertama tidak boleh kosong';
                  }
                  if (num.tryParse(value.trim()) == null) {
                    return 'Masukkan angka yang valid';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: controller.angka2Controller,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Masukkan Angka Kedua',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Angka kedua tidak boleh kosong';
                  }
                  if (num.tryParse(value.trim()) == null) {
                    return 'Masukkan angka yang valid';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: controller.hitungPenjumlahan,
                child: const Text('Jumlahkan'),
              ),
              const SizedBox(height: 20),
              Center(
                child: Obx(
                  () => Text(
                    'Jumlah Perhitungan: ${controller.jumlahPerhitungan.value}',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Center(
                child: Obx(() {
                  final data = controller.dataPenjumlahan.value;
                  return GestureDetector(
                    onTap: () => Get.to(() => const DetailPage()),
                    child: Text(
                      data == null
                          ? 'Belum ada data'
                          : 'Hasil: ${data.hasil} (Tekan untuk detail)',
                      style: TextStyle(
                        fontSize: 16,
                        color: data == null ? Colors.grey[700] : Colors.blue,
                        fontWeight: FontWeight.w500,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}