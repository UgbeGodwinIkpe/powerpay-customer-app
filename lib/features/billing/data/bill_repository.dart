import 'package:dio/dio.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/api_endpoints.dart';

class BillRepository {
  final Dio _dio = ApiClient.dio;

  Future<Response> getBills() {
    return _dio.get(ApiEndpoints.bills);
  }
}