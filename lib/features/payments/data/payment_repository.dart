import 'package:dio/dio.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/api_endpoints.dart';
import '../models/payment_history.dart';

class PaymentRepository {
  final Dio _dio = ApiClient.dio;

  Future<Response> initializePayment({
    required String billId,
    required double amount,
  }) {
    return _dio.post(
      ApiEndpoints.initializePayment,
      data: {
        "billId": billId,
        "amount": amount,
      },
    );
  }

  Future<Response> verifyPayment({
    required String reference,
  }) {
    return _dio.get("${ApiEndpoints.verifyPayment}/$reference");
  }

  Future<List<PaymentHistory>> paymentHistory() async {
    final response = await _dio.get("/payments/history");

    return (response.data["data"] as List)
        .map((e) => PaymentHistory.fromJson(e))
        .toList();
  }
}

