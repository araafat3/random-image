import 'package:random_image/data/datasources/remote_image_datasource.dart';
import 'package:random_image/domain/entities/image_entity.dart';
import 'package:random_image/domain/repositories/image_repository.dart';

class ImageRepositoryImpl implements ImageRepository {
  final RemoteImageDataSource remoteDataSource;

  ImageRepositoryImpl({required this.remoteDataSource});

  @override
  Future<ImageEntity> fetchRandomImage() async {
    try {
      return await remoteDataSource.fetchImage();
    } catch (e){
      rethrow;
    }
  }
}