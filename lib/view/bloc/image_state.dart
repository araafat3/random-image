import 'dart:ui';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

abstract class ImageState extends Equatable {
  const ImageState();

  @override
  List<Object> get props => [];
}

class ImageInitial extends ImageState {
  const ImageInitial();
}

class ImageLoading extends ImageState {
  const ImageLoading();
}

class ImageLoaded extends ImageState {
  final String imageUrl;
  final Color backgroundColor;
  final Color buttonTextColor;

  const ImageLoaded({
    required this.imageUrl,
    required this.backgroundColor,
    required this.buttonTextColor,
  });

  @override
  List<Object> get props => [imageUrl, backgroundColor, buttonTextColor];
}

class ImageError extends ImageState {
  final String message;
  final Color backgroundColor;
  final Color buttonTextColor;

  const ImageError({
    required this.message,
    this.backgroundColor = const Color(0xFFB71C1C),
    this.buttonTextColor = Colors.white,
  });

  @override
  List<Object> get props => [message, backgroundColor, buttonTextColor];
}