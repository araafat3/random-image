import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:palette_generator/palette_generator.dart';
import 'package:random_image/core/models/network_exception.dart';
import 'package:random_image/domain/usecases/fetch_random_image.dart';
import 'package:random_image/view/bloc/image_state.dart';
import 'package:random_image/view/bloc/models/color_palette_model.dart';

import 'image_events.dart';

class ImageBloc extends Bloc<ImageEvent, ImageState> {
  final FetchRandomImage fetchImageUseCase;

  ImageBloc({required this.fetchImageUseCase})
      : super(const ImageError(
    message: 'Tap "Another" to load an image.',
    backgroundColor: Colors.blueGrey,
    buttonTextColor: Colors.white,
  )) {
    on<FetchNewImageEvent>(_onFetchNewImage);

    add(const FetchNewImageEvent());
  }

  Future<ColorPalette> _getDominantColor(String imageUrl) async {
    try {
      final PaletteGenerator generator =
      await PaletteGenerator.fromImageProvider(
        NetworkImage(imageUrl),
        size: const Size(200, 200),
        maximumColorCount: 20,
      );

      final dominantColor = generator.dominantColor?.color ??
          generator.vibrantColor?.color ??
          Colors.blueGrey.shade900;

      final onColor = dominantColor.computeLuminance() > 0.5
          ? Colors.black
          : Colors.white;

      return ColorPalette(dominantColor, onColor);
    } catch (e) {
      print('Error generating palette: $e');
      return const ColorPalette(Color(0xFFB71C1C), Colors.white);
    }
  }

  Future<void> _onFetchNewImage(
      FetchNewImageEvent event,
      Emitter<ImageState> emit,
      ) async {
    if (state is ImageLoading) return;
    emit(const ImageLoading());

    try {
      final imageEntity = await fetchImageUseCase.execute();

      final palette = await _getDominantColor(imageEntity.url+"?w=400&h=400");

      emit(ImageLoaded(
        imageUrl: imageEntity.url+"?w=400&h=400",
        backgroundColor: palette.color,
        buttonTextColor: palette.onColor,
      ));
    } on NetworkException catch (e) {
      emit(ImageError(
        message: e.message,
        backgroundColor: Colors.red.shade800,
        buttonTextColor: Colors.white,
      ));
    }
  }
}