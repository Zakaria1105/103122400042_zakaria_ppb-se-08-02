import 'package:flutter/material.dart';
import '../widgets/welcome_header.dart';
import '../widgets/score_card.dart';
import '../widgets/riwayat_tes_list.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              WelcomeHeader(),
              SizedBox(height: 24),
              ScoreCard(),
              SizedBox(height: 28),
              Text(
                'Riwayat Tes',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: 8),
              // Expanded memaksa ListView untuk menempati sisa ruang yang ada,
              // sehingga bagian atas (header & kartu) tetap diam saat di-scroll.
              Expanded(
                child: RiwayatTesList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}