import 'package:flutter/material.dart';
import 'smart_search_bar.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Crop Disease Demo',
      home: Scaffold(
        appBar: AppBar(title: const Text('Crop Disease App')),
        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: SmartSearchBar(
            onSearch: (query) {
              print("Search query: $query");
            },
            onImageSearch: (XFile image) {
              print("Image path: ${image.path}");
            },
          ),
        ),
      ),
    );
  }
}
