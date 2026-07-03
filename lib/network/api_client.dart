import 'package:dio/dio.dart';
import 'package:flive/network/api_constants.dart';
import 'package:flive/network/api_key.dart';

class ApiClient {
  ApiClient._() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: ApiConstants.connectTimeout,
        receiveTimeout: ApiConstants.receiveTimeout,
        headers: {"x-apisports-key": ApiKey.footballApiKey},
      ),
    );
  }

  static final ApiClient _instans = ApiClient._();

  factory ApiClient() => _instans;
  late final Dio dio;

  Future<Response<dynamic>> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return await dio.get(
      path,
      options: options,
      queryParameters: queryParameters,
    );
  }
}
