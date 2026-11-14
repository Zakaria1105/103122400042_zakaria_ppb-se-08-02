import 'package:flutter/material.dart';
import 'comic_detail_page.dart';
import 'comic_edit_page.dart';

void main() {
  runApp(const MyApp());
}

class Comic {
  String title;
  String category;
  String description;

  Comic({
    required this.title,
    required this.category,
    required this.description,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daftar Komik',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const ComicListPage(),
    );
  }
}

class ComicListPage extends StatefulWidget {
  const ComicListPage({super.key});

  @override
  State<ComicListPage> createState() => _ComicListPageState();
}

class _ComicListPageState extends State<ComicListPage> {
  final List<String> _categories = ['Manga', 'Action', 'Fantasy', 'Fanatsy'];

  final List<Comic> _comics = [
    Comic(
      title: 'Boku no Hero Academia',
      category: 'Manga',
      description:
          'Boku no Hero Academia adalah manga karya Kohei Horikoshi.',
    ),
    Comic(
      title: 'Jujutsu Kaisen',
      category: 'Action',
      description: 'Jujutsu Kaisen adalah manga karya Gege Akutami.',
    ),
  ];

  void _showAddComicDialog() {
    final TextEditingController titleController = TextEditingController();
    final TextEditingController descriptionController = TextEditingController();
    String selectedCategory = _categories.first;

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Tambah Komik Baru'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(
                    labelText: 'Judul',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: descriptionController,
                  decoration: const InputDecoration(
                    labelText: 'Deskripsi',
                  ),
                ),
                const SizedBox(height: 16),
                DropdownMenu<String>(
                  initialSelection: selectedCategory,
                  expandedInsets: EdgeInsets.zero,
                  dropdownMenuEntries: _categories
                      .map(
                        (category) => DropdownMenuEntry<String>(
                          value: category,
                          label: category,
                        ),
                      )
                      .toList(),
                  onSelected: (String? value) {
                    if (value != null) {
                      selectedCategory = value;
                    }
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (titleController.text.trim().isNotEmpty &&
                    descriptionController.text.trim().isNotEmpty) {
                  setState(() {
                    _comics.add(
                      Comic(
                        title: titleController.text.trim(),
                        category: selectedCategory,
                        description: descriptionController.text.trim(),
                      ),
                    );
                  });
                  Navigator.pop(dialogContext);
                }
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _openEditPage(int index) async {
    final Comic? updatedComic = await Navigator.push<Comic>(
      context,
      MaterialPageRoute(
        builder: (context) => ComicEditPage(
          comic: _comics[index],
          categories: _categories,
        ),
      ),
    );

    if (updatedComic != null) {
      setState(() {
        _comics[index] = updatedComic;
      });
    }
  }

  void _deleteComic(int index) {
    final String deletedTitle = _comics[index].title;
    setState(() {
      _comics.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Data "$deletedTitle" sudah dihapus'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Komik'),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: _comics.length,
        itemBuilder: (context, index) {
          final comic = _comics[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ComicDetailPage(comic: comic),
                ),
              );
            },
            onLongPress: () => _openEditPage(index),
            onDoubleTap: () => _deleteComic(index),
            child: Card(
              margin: const EdgeInsets.symmetric(vertical: 4.0),
              child: ListTile(
                leading: const Icon(Icons.book, color: Colors.blue),
                title: Text(comic.title),
                subtitle: Text(comic.category),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddComicDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}