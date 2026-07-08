import 'package:dio/dio.dart';
import 'package:flive/core/utils/date_formatter.dart';
import 'package:flive/network/api_client.dart';
import 'package:flive/network/api_endpoints.dart';

class FixtureService {
  final ApiClient _apiClient = ApiClient();

  Future<Response<dynamic>> getFixtures({required DateTime data}) async {
  final formattedDate = DateFormatter.formatApiDate(data);

    return  _apiClient.get(
      ApiEndpoints.fixtures,
      queryParameters: {"date": formattedDate},
    );
  }
}
