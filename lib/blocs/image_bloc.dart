import 'dart:async';
import '../models/image_model.dart';
import '../repositories/image_repository.dart';

class ImageBloc {
  final _repository = ImageRepository();
  final _imageController = StreamController<List<ImageModel>>();

  Stream<List<ImageModel>> get images => _imageController.stream;

  void fetchImages() {
    final images = _repository.fetchImages();
    _imageController.sink.add(images);
  }

  void dispose() {
    _imageController.close();
  }
}
