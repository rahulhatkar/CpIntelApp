import 'package:dio/dio.dart';

import 'api_response.dart';
import 'dio_client.dart';

class ApiService {
  ApiService({DioClient? client}) : _dio = (client ?? DioClient()).dio;

  final Dio _dio;

  Future<ApiResponse<dynamic>> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    final response = await _dio.get<dynamic>(
      path,
      queryParameters: queryParameters,
    );
    return ApiResponse(data: response.data, statusCode: response.statusCode);
  }

  Future<ApiResponse<dynamic>> post(String path, {dynamic data}) async {
    final response = await _dio.post<dynamic>(path, data: data);
    return ApiResponse(data: response.data, statusCode: response.statusCode);
  }

  Future<ApiResponse<dynamic>> put(String path, {dynamic data}) async {
    final response = await _dio.put<dynamic>(path, data: data);
    return ApiResponse(data: response.data, statusCode: response.statusCode);
  }

  Future<ApiResponse<dynamic>> patch(String path, {dynamic data}) async {
    final response = await _dio.patch<dynamic>(path, data: data);
    return ApiResponse(data: response.data, statusCode: response.statusCode);
  }

  Future<ApiResponse<dynamic>> delete(String path, {dynamic data}) async {
    final response = await _dio.delete<dynamic>(path, data: data);
    return ApiResponse(data: response.data, statusCode: response.statusCode);
  }

  Future<ApiResponse<dynamic>> uploadMultipart(
    String path,
    FormData formData,
  ) async {
    final response = await _dio.post<dynamic>(path, data: formData);
    return ApiResponse(data: response.data, statusCode: response.statusCode);
  }

  Future<void> download(String url, String savePath) {
    return _dio.download(url, savePath);
  }
}
