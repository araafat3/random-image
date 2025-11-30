import 'dart:convert';

import 'package:random_image/domain/entities/image_entity.dart';

ImageModel imageModelFromJson(String str) => ImageModel.fromJson(json.decode(str));

class ImageModel extends ImageEntity {
  const ImageModel({required String url}) : super(url: url);

  factory ImageModel.fromJson(Map<String, dynamic> json) {
    return ImageModel(url: json['url']??"");
  }
}