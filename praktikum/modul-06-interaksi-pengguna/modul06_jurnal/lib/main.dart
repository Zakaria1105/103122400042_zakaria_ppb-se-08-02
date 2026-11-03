import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class TechData {
  final String name;
  final String platform;
  final String lang;
  final DateTime date;
  final String colorName;

  TechData({
    required this.name,
    required this.platform,
    required this.lang,
    required this.date,
    required this.colorName,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jurnal ListView + FAB',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const JurnalScreen(),
    );
  }
}

class JurnalScreen extends StatefulWidget {
  const JurnalScreen({super.key});

  @override
  State<JurnalScreen> createState() => _JurnalScreenState();
}

class _JurnalScreenState extends State<JurnalScreen> {
  final List<TechData> _techList = [];

  Color _getColor(String colorName) {
    switch (colorName) {
      case 'Blue':
        return Colors.blue;
      case 'Red':
        return Colors.red;
      case 'Green':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  void _showAddDialog() {
    final TextEditingController nameController = TextEditingController();
    final TextEditingController platformController = TextEditingController();
    final TextEditingController langController = TextEditingController();
    DateTime? selectedDate;
    String? selectedColor;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              title: const Text('Add New Tech'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(labelText: 'Tech Name'),
                    ),
                    TextField(
                      controller: platformController,
                      decoration: const InputDecoration(labelText: 'Platform'),
                    ),
                    TextField(
                      controller: langController,
                      decoration: const InputDecoration(labelText: 'Lang'),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          selectedDate == null
                              ? 'No date selected'
                              : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                        ),
                        TextButton(
                          onPressed: () async {
                            final DateTime? pickedDate = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(2000),
                              lastDate: DateTime(2100),
                            );
                            if (pickedDate != null) {
                              setStateDialog(() {
                                selectedDate = pickedDate;
                              });
                            }
                          },
                          child: const Text('Select Date'),
                        ),
                      ],
                    ),
                    DropdownButtonFormField<String>(
                      decoration: const InputDecoration(labelText: 'Choose Color'),
                      value: selectedColor,
                      items: ['Blue', 'Red', 'Green']
                          .map((color) => DropdownMenuItem(
                                value: color,
                                child: Text(color),
                              ))
                          .toList(),
                      onChanged: (value) {
                        setStateDialog(() {
                          selectedColor = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text('Cancel'),
                ),
                TextButton(
                  onPressed: () {
                    if (nameController.text.isNotEmpty &&
                        platformController.text.isNotEmpty &&
                        langController.text.isNotEmpty &&
                        selectedDate != null &&
                        selectedColor != null) {
                      
                      setState(() {
                        _techList.add(TechData(
                          name: nameController.text,
                          platform: platformController.text,
                          lang: langController.text,
                          date: selectedDate!,
                          colorName: selectedColor!,
                        ));
                      });
                      Navigator.of(context).pop();
                    }
                  },
                  child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Jurnal ListView + FAB'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: _techList.isEmpty
          ? const Center(child: Text('Tidak ada data'))
          : ListView.builder(
              itemCount: _techList.length,
              itemBuilder: (context, index) {
                final item = _techList[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: _getColor(item.colorName),
                    ),
                    title: Text(item.name),
                    subtitle: Text(
                      '${item.platform} - ${item.lang}\nDate: ${item.date.day}/${item.date.month}/${item.date.year}',
                    ),
                    isThreeLine: true,
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('FAB Clicked'),
              action: SnackBarAction(
                label: 'Add',
                onPressed: () {
                  _showAddDialog();
                },
              ),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}