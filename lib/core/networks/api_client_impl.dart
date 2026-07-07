import 'package:dio/dio.dart';
import 'package:production_ready_app/core/error/exception.dart';
import 'package:production_ready_app/core/networks/api_client.dart';

class ApiClientImpl implements ApiClient {
  ApiClientImpl({required Dio dio}) : _dio = dio;

  final Dio _dio;

  @override
  Future<dynamic> get(String path) async {
    try {
      final response = await _dio.get(path);
      return response.data;
    } on DioException catch (e) {
      switch (e.response?.statusCode) {
        case 401:
          throw UnauthorizedException("Unauthorized");
        case 404:
          throw ServerException("Not Found");
        case 500:
          throw ServerException("Internal server error");
        default:
          throw NetworkException(e.message ?? "Unknown error");
      }
    }
  }
}
