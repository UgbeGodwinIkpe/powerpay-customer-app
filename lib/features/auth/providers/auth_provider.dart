import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:powerpay/core/storage/secure_storage.dart';
import 'package:powerpay/features/auth/models/auth_state.dart';
import 'package:powerpay/features/auth/models/login_response.dart';

import '../data/auth_repository.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository();
});

class ActivationResult {
  final String? phone;
  final String? error;

  ActivationResult({
    this.phone,
    this.error,
  });

  bool get isSuccess => phone != null;
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier(this.ref) : super(const AuthState());

  final Ref ref;

  Future<String?> login({
    required String phoneNumber,
    required String password,
  }) async {
    try {
      // print({phoneNumber,password});
      final response = await ref
          .read(authRepositoryProvider)
          .login(
            phoneNumber: phoneNumber,
            password: password,
          );
      

      final token = response.data["data"]["token"];

      // Save token
      await SecureStorage().saveToken(token);

      // state = const AuthState();
      final user = UserModel.fromJson(response.data["data"]["user"]);
      

      state = AuthState(
        isAuthenticated: true,
        user: user,
      );

      // return true;
      return null; // Success

    } on DioException catch (e) {
    if (e.response != null) {
      return e.response?.data["message"] ?? "Login failed";
    }

    return "Unable to connect to the server.";
    }catch (err) {
      return "Something went wrong.";
    }
  }
  Future<void> checkAuth() async {
    state = state.copyWith(isLoading: true);

    try {
      final token = await SecureStorage().getToken();
      // print(token);
      if (token == null) {
        state = const AuthState();
        return;
      }

      final response = await ref.read(authRepositoryProvider).me();
      // print(response);
      final user = UserModel.fromJson(response.data["data"]);
      // print(user);

      state = AuthState(
        isAuthenticated: true,
        user: user,
      );
      // print("Notifier state: ${state.isAuthenticated}");
    } catch (e) {
      // print("CHECK AUTH ERROR: $e");
      // print(stackTrace);

      await SecureStorage().clear();

      state = const AuthState();
    }
  }

  Future<void> logout() async {
    await SecureStorage().clear();

    state = const AuthState();
  }

  Future<String?> forgotPassword({
    required String phone,
  }) async {
    try {
      await ref.read(authRepositoryProvider).forgotPassword(
        phone: phone,
      );

      return null;
    } on DioException catch (e) {
      if (e.response != null) {
        return e.response?.data["message"] ?? "Request failed";
      }

      return "Unable to connect to the server.";
    } catch (_) {
      return "Something went wrong.";
    }
  }


  Future<String?> verifyOTP({
    required String phone,
    required String code,
  }) async {
    try {
      await ref.read(authRepositoryProvider).verifyOTP(
        phone: phone,
        code: code,
      );

      return null;
    } on DioException catch (e) {
      if (e.response != null) {
        return e.response?.data["message"] ?? "Verification failed";
      }

      return "Unable to connect to the server.";
    } catch (_) {
      return "Something went wrong.";
    }
  }

  Future<String?> resetPassword({
    required String phone,
    required String otp,
    required String newPassword,
  }) async {
    try {
      print({phone, otp, newPassword});
      await ref.read(authRepositoryProvider).resetPassword(
        phone: phone,
        otp: otp,
        newPassword: newPassword,
      );

      return null;
    } on DioException catch (e) {
      if (e.response != null) {
        return e.response?.data["message"] ?? "Password reset failed";
      }

      return "Unable to connect to the server.";
    } catch (_) {
      return "Something went wrong.";
    }
  }

  Future<ActivationResult> activateAccount({
    required String accountNumber,
    required String meterNumber,
  }) async {
    try {
      final response = await ref.read(authRepositoryProvider).activateAccount(
            accountNumber: accountNumber,
            meterNumber: meterNumber,
          );

      final phone = response.data["data"]["phone"];

      return ActivationResult(phone: phone);

    } on DioException catch (e) {

      return ActivationResult(
        error: e.response?.data["message"] ??
            "Activation failed",
      );

    } catch (_) {

      return ActivationResult(
        error: "Something went wrong.",
      );

    }
  }

  Future<String?> createPassword({
    required String phone,
    required String password,
  }) async {
    try {

      await ref.read(authRepositoryProvider).createPassword(
            phone: phone,
            password: password,
          );

      return null;

    } on DioException catch (e) {

      if (e.response != null) {
        return e.response?.data["message"];
      }

      return "Unable to connect.";

    } catch (_) {

      return "Something went wrong.";

    }
  }

}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(ref);
});