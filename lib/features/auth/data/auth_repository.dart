import 'package:dio/dio.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/api_endpoints.dart';

class AuthRepository {
  final Dio _dio = ApiClient.dio;

  Future<Response> activate({
    required String phoneNumber,
    required String meterNumber,
  }) {
    return _dio.post(
      ApiEndpoints.activate,
      data: {
        "phoneNumber": phoneNumber,
        "meterNumber": meterNumber,
      },
    );
  }

  Future<Response> verifyOTP({
    required String phone,
    required String code,
  }) {
    return _dio.post(
      ApiEndpoints.verifyOtp,
      data: {
        "phone": phone,
        "code": code,
      },
    );
  }

  Future<Response> createPassword({
    required String phone,
    required String password,
  }) {
    return _dio.post(
      "/auth/create-password",
      data: {
        "phone": phone,
        "password": password,
      },
    );
  }

  Future<Response> login({
    required String phoneNumber,
    required String password,
  }) {
    return _dio.post(
      ApiEndpoints.login,
      data: {
        "phoneNumber": phoneNumber,
        "password": password,
      },
    );
  }

  Future<Response> me() {
    return _dio.get(ApiEndpoints.me);
  }


  Future<Response> forgotPassword({
    required String phone,
  }) {
    return _dio.post(
      ApiEndpoints.forgotPassword,
      data: {
        "phone": phone,
      },
    );
  }

  
  Future<Response> resetPassword({
    required String phone,
    required String otp,
    required String newPassword,
  }) {
    return _dio.post(
      ApiEndpoints.resetPassword,
      data: {
        "phone": phone,
        "otp": otp,
        "newPassword": newPassword,
      },
    );
  }

  Future<Response> activateAccount({
    required String accountNumber,
    required String meterNumber,
  }) {
    return _dio.post(
      ApiEndpoints.activateAccount,
      data: {
        "accountNumber": accountNumber,
        "meterNumber": meterNumber,
      },
    );
  }

  
}