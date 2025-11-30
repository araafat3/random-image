import 'package:random_image/data/models/image_model.dart';

abstract class RemoteImageDataSource {
  Future<ImageModel> fetchImage();
}