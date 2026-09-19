import 'package:dio/dio.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/api_endpoints.dart';

class DashboardRepository {
  final Dio _dio = ApiClient.dio;

  Future<Response> getDashboard() {
    
    return _dio.get(ApiEndpoints.dashboard);
  }
}