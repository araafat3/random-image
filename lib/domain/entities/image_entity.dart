import 'package:equatable/equatable.dart';

class ImageEntity extends Equatable {
  final String url;

  const ImageEntity({required this.url});

  @override
  List<Object> get props => [url];
}