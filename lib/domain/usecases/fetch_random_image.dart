import 'package:random_image/domain/entities/image_entity.dart';
import 'package:random_image/domain/repositories/image_repository.dart';

class FetchRandomImage {
  final ImageRepository repository;

  FetchRandomImage(this.repository);

  Future<ImageEntity> execute() {
    return repository.fetchRandomImage();
  }
}