import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:palette_generator/palette_generator.dart';
import 'package:random_image/data/repositories/image_repository_impl.dart';
import 'package:random_image/domain/repositories/image_repository.dart' show ImageRepository;
import 'package:random_image/domain/usecases/fetch_random_image.dart';
import 'package:random_image/view/bloc/image_bloc.dart';
import 'package:random_image/view/screens/random_image_screen.dart';
import 'data/datasources/remote_image_datasource.dart';
import 'data/datasources/remote_image_datasource_impl.dart';

void main() {
  runApp(const ImageApp());
}

class ImageApp extends StatelessWidget {
  const ImageApp({super.key});

  ImageBloc _setupBloc() {
    final RemoteImageDataSource remoteDataSource = RemoteImageDataSourceImpl();
    final ImageRepository repository =
    ImageRepositoryImpl(remoteDataSource: remoteDataSource);

    final useCase = FetchRandomImage(repository);
    return ImageBloc(fetchImageUseCase: useCase);
  }

  @override
  Widget build(BuildContext context) {
    // Basic setup for light and dark mode support
    return MaterialApp(
      title: 'Random Image App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.blueGrey,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        useMaterial3: true,
      ),
      home: BlocProvider(
          create: (context) => _setupBloc(),
          child: const RandomImageScreen()
      ),
    );
  }
}