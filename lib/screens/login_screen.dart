import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ImageListScreen extends StatefulWidget {
  const ImageListScreen({super.key});

  @override
  State<ImageListScreen> createState() => _ImageListScreenState();
}

class _ImageListScreenState extends State<ImageListScreen> {
  List<dynamic> _images = [];

  @override
  void initState() {
    super.initState();
    fetchImages();
  }

  Future<void> fetchImages() async {
    final url = Uri.parse("https://picsum.photos/v2/list?limit=10");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      setState(() {
        _images = jsonDecode(response.body);
      });
    } else {
      throw Exception('Failed to load images');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Picsum Gallery')),
      body: _images.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: _images.length,
        itemBuilder: (context, index) {
          final image = _images[index];
          final double width = MediaQuery.of(context).size.width;
          final double height = (width / image['width']) * image['height'];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(
                image['download_url'],
                width: width,
                height: height,
                fit: BoxFit.cover,
              ),
              const SizedBox(height: 5),
              Text(image['author']),
              const SizedBox(height: 15),
            ],
          );
        },
      ),
    );
  }
}
