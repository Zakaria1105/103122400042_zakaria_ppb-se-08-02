import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class AppDetail {
  final String title;
  final String platform;
  final String languages;
  final Color color;

  const AppDetail({
    required this.title,
    required this.platform,
    required this.languages,
    required this.color,
  });
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<AppDetail> items = const [
    AppDetail(
      title: 'Native App',
      platform: 'Android, iOS',
      languages: 'Java, Kotlin, Swift, C#',
      color: Colors.red,
    ),
    AppDetail(
      title: 'Hybrid App',
      platform: 'Android, iOS, Web',
      languages: 'JavaScript, Dart',
      color: Colors.grey,
    ),
  ];

  void _showDetailDialog(BuildContext context, AppDetail item) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Detail'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.title,
                style: const TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 6),
              Text(item.platform),
              const SizedBox(height: 4),
              Text(item.languages),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Close',
                style: TextStyle(color: Colors.green),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ListView dengan Dialog'),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: item.color,
            ),
            title: Text(
              item.title,
              style: const TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Text(item.platform),
            onTap: () => _showDetailDialog(context, item),
          );
        },
      ),
    );
  }
}