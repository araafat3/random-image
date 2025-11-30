import 'dart:ui';

import 'package:equatable/equatable.dart';

class ColorPalette extends Equatable {
  final Color color;
  final Color onColor;

  const ColorPalette(this.color, this.onColor);

  @override
  List<Object?> get props => [color, onColor];
}