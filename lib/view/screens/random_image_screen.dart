import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:random_image/core/constants/api_constants.dart';
import 'package:random_image/view/bloc/image_bloc.dart';
import 'package:random_image/view/bloc/image_events.dart';
import 'package:random_image/view/bloc/image_state.dart';

class RandomImageScreen extends StatelessWidget {
  const RandomImageScreen({super.key});

  // Widget to handle image display and loading state
  Widget _buildImageWidget(BuildContext context, ImageState state) {
    Color indicatorColor = Colors.white;
    if (state is ImageLoaded) {
      indicatorColor = state.buttonTextColor;
    } else if (state is ImageError) {
      indicatorColor = state.buttonTextColor;
    }

    if (state is ImageLoading) {
      return Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(indicatorColor),
          strokeWidth: 5,
        ),
      );
    }

    if (state is ImageError) {
      return Container(
        color: state.backgroundColor.withOpacity(0.8),
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.warning_amber,
                color: state.buttonTextColor,
                size: 60,
              ),
              const SizedBox(height: 10),
              Text(
                state.message,
                textAlign: TextAlign.center,
                style: TextStyle(color: state.buttonTextColor, fontSize: 16),
              ),
            ],
          ),
        ),
      );
    }

    if (state is ImageLoaded) {
      return CachedNetworkImage(
        imageUrl: state.imageUrl+"?w=400&h=400",
        fit: BoxFit.cover,
        fadeInDuration: transitionDuration,
        // Loading placeholder while image is downloading
        placeholder: (context, url) => Container(
          color: Colors.black12,
          child: const Center(
            child: Icon(Icons.downloading, color: Colors.white38),
          ),
        ),
        // Error widget if the image fails to load (e.g., 404)
        errorWidget: (context, url, error) {
          return Container(
            color: Colors.red.shade900,
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.broken_image, color: Colors.white, size: 40),
                  Text('Image Failed to Render', style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
          );
        },
      );
    }

    return Container(color: Colors.blueGrey);
  }

  @override
  Widget build(BuildContext context) {
    // Listen to state changes using BlocBuilder with ImageBloc
    return BlocBuilder<ImageBloc, ImageState>(
      builder: (context, state) {
        // Default colors for initial/loading state
        Color backgroundColor = Colors.blueGrey.shade900;
        Color buttonTextColor = Colors.white;
        bool isLoading = false;

        // Update colors and loading status based on the current state
        if (state is ImageLoaded) {
          backgroundColor = state.backgroundColor;
          buttonTextColor = state.buttonTextColor;
        } else if (state is ImageLoading) {
          isLoading = true;
          // Use colors from the previous state for a smoother transition
          final previousState = context.read<ImageBloc>().state;
          if (previousState is ImageLoaded) {
            backgroundColor = previousState.backgroundColor;
            buttonTextColor = previousState.buttonTextColor;
          } else if (previousState is ImageError) {
            backgroundColor = previousState.backgroundColor;
            buttonTextColor = previousState.buttonTextColor;
          }
        } else if (state is ImageError) {
          backgroundColor = state.backgroundColor;
          buttonTextColor = state.buttonTextColor;
        }


        return AnimatedContainer(
          duration: transitionDuration,
          color: backgroundColor,
          curve: Curves.easeInOut,
          child: Scaffold(
            backgroundColor: Colors.transparent, // Show AnimatedContainer background
            appBar: AppBar(
              title: Text(
                'Image Viewer',
                style: TextStyle(color: buttonTextColor),
              ),
              backgroundColor: Colors.transparent,
              elevation: 0,
              systemOverlayStyle: SystemUiOverlayStyle(
                statusBarColor: Colors.transparent,
                statusBarIconBrightness:
                buttonTextColor == Colors.white ? Brightness.light : Brightness.dark,
              ),
            ),
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AspectRatio(
                      aspectRatio: 1.0,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.5),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: _buildImageWidget(context, state),
                        ),
                      ),
                    ),
                    const SizedBox(height: 48),
                    SizedBox(
                      width: 250,
                      height: 56,
                      child: ElevatedButton(
                        // Dispatch the FetchNewImageEvent on press
                        onPressed: isLoading ? null : () => context.read<ImageBloc>().add(const FetchNewImageEvent()),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: buttonTextColor.withOpacity(0.95),
                          foregroundColor: backgroundColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 10,
                          shadowColor: Colors.black.withOpacity(0.5),
                          textStyle: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        child: Text(
                          isLoading ? 'Loading...' : 'Another',
                          semanticsLabel: isLoading ? 'Loading new image' : 'Load another random image',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}