import 'dart:convert';

import 'package:random_image/core/constants/api_constants.dart';
import 'package:random_image/core/dio_client.dart';
import 'package:random_image/data/datasources/remote_image_datasource.dart';
import 'package:random_image/data/models/image_model.dart';

class RemoteImageDataSourceImpl implements RemoteImageDataSource {

  @override
  Future<ImageModel> fetchImage() async {
    try{
      final response = await DioClient().get(imageEndpoint);
      return imageModelFromJson(jsonEncode(response.data));
    } catch(e){
      rethrow;
    }
  }
}