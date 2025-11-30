import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:random_image/core/constants/api_constants.dart';
import 'package:random_image/core/models/network_exception.dart';

class DioClient {
  static final Dio _dio = Dio(
    BaseOptions(
        baseUrl: apiBaseUrl, // Set base URL here
        connectTimeout: const Duration(seconds: 5),
        receiveTimeout: const Duration(seconds: 3),
        headers: {
          'Accept': 'application/json',
        }
    ),
  )..interceptors.add(PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        compact: true,
        maxWidth: 90,
      )
  );
  // imageEndpoint
  Future<Response> get(String path) async {
    try {
      final response = await _dio.get(path);

      if (response.statusCode == 200) {
        return response;
      } else {
        throw NetworkException(
          'Server returned unexpected status code.',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      String errorMsg;
      if (e.type == DioExceptionType.connectionTimeout || e.type == DioExceptionType.receiveTimeout) {
        errorMsg = 'Connection timed out. Please try again.';
      } else if (e.type == DioExceptionType.unknown) {
        errorMsg = 'No internet connection or host unreachable.';
      } else if (e.response != null) {
        errorMsg = 'HTTP Error: ${e.response!.statusCode}';
      } else {
        errorMsg = 'An unknown network error occurred.';
      }
      debugPrint('Dio error in DioClient: $errorMsg, Details: $e');
      throw NetworkException(errorMsg, statusCode: e.response?.statusCode);
    } catch (e) {
      debugPrint('General error in DioClient: $e');
      throw NetworkException('An unexpected error occurred during the request.');
    }
  }
}