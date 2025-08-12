import 'package:flutter/material.dart';
import '../models/image_model.dart';

class ImageTile extends StatelessWidget {
  final ImageModel image;

  ImageTile({required this.image});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(10),
      child: ListTile(
        leading: Image.network(image.url),
        title: Text(image.title),
      ),
    );
  }
}
