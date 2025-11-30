import 'package:random_image/domain/entities/image_entity.dart';

abstract class ImageRepository {
  Future<ImageEntity> fetchRandomImage();
}