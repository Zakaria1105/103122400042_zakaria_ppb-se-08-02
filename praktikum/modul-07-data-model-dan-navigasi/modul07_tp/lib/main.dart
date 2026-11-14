import 'dart:developer';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class ComicItem {
  final String title;
  final String category;
  final String description;
  final Color color;

  const ComicItem({
    required this.title,
    required this.category,
    required this.description,
    required this.color,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "YourName's Comic Books",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const ComicListScreen(),
    );
  }
}

class ComicListScreen extends StatefulWidget {
  const ComicListScreen({super.key});

  @override
  State<ComicListScreen> createState() => _ComicListScreenState();
}

class _ComicListScreenState extends State<ComicListScreen> {
  static const double _versionTag = 1.0;

  final List<ComicItem> _comics = const [
    ComicItem(
      title: 'Boku no Hero Academia',
      category: 'Manga',
      description:
          'Boku no Hero Academia adalah manga shōnen Jepang karya Kōhei Horikoshi '
          'yang mengisahkan tentang Izuku Midoriya, seorang anak tanpa kekuatan di '
          'dunia di mana hampir semua orang memilikinya. Ia kemudian bertemu All Might '
          'dan mulai perjalanan menjadi pahlawan.',
      color: Colors.amber,
    ),
    ComicItem(
      title: 'Jujutsu Kaisen',
      category: 'Manga',
      description:
          'Jujutsu Kaisen adalah manga shōnen Jepang karya Gege Akutami. Bercerita '
          'tentang Yuji Itadori yang terlibat dalam dunia kutukan setelah menelan '
          'salah satu jari Ryomen Sukuna. Manga ini terbit di Weekly Shōnen Jump '
          'sejak 2018 dan telah diadaptasi menjadi anime populer.',
      color: Colors.blue,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    const double versionTagLocal = _versionTag;
    log('Version tag: $versionTagLocal');

    return Scaffold(
      appBar: AppBar(
        title: const Text("Zakaria Comic Books"),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: _comics.length,
        itemBuilder: (context, index) {
          final comic = _comics[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 6.0),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: comic.color,
              ),
              title: Text(
                comic.title,
                style: TextStyle(
                  color: comic.color,
                  fontWeight: FontWeight.w600,
                ),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ComicDetailScreen(comic: comic),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class ComicDetailScreen extends StatelessWidget {
  final ComicItem comic;

  const ComicDetailScreen({
    super.key,
    required this.comic,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(comic.title),
        backgroundColor: comic.color,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              comic.title,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: comic.color,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              comic.category,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              comic.description,
              style: const TextStyle(fontSize: 14),
              textAlign: TextAlign.justify,
            ),
            const Spacer(),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('KEMBALI'),
            ),
          ],
        ),
      ),
    );
  }
}