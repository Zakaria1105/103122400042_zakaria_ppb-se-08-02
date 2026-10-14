import 'package:flutter/material.dart';
import '../Data/riwayat_tes_data.dart';

class RiwayatTesList extends StatelessWidget {
  const RiwayatTesList({super.key}); // Penulisan super parameter terbaru

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: riwayatTes.length,
      itemBuilder: (context, index) {
        final data = riwayatTes[index];
        
        // Menangani null-safety dari Map
        final String tanggal = data['tanggalTes'] ?? 'Tidak ada tanggal';
        final String nilai = data['nilai'] ?? '0';
        
        return Container(
          decoration: const BoxDecoration(
            border: Border(
              bottom: BorderSide(color: Colors.black12, width: 1.0),
            ),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 4.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Tanggal tes: $tanggal',
                style: const TextStyle(
                  color: Colors.blue,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                'Nilai: $nilai',
                style: const TextStyle(
                  color: Colors.blue,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}