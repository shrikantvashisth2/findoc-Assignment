import '../models/image_model.dart';

class ImageRepository {
  List<ImageModel> fetchImages() {
    return [
      ImageModel(url: 'https://via.placeholder.com/150', title: 'Image 1'),
      ImageModel(url: 'https://via.placeholder.com/150', title: 'Image 2'),
      ImageModel(url: 'https://via.placeholder.com/150', title: 'Image 3'),
    ];
  }
}
