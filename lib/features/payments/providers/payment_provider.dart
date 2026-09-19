import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:powerpay/features/payments/models/payment_initialize_response.dart';

import '../data/payment_repository.dart';

final paymentRepositoryProvider = Provider((ref) => PaymentRepository());

class PaymentNotifier extends StateNotifier<bool> {
  PaymentNotifier(this.ref) : super(false);

  final Ref ref;

  Future<PaymentInitializeResponse?> initializePayment({
    required String billId,
    required double amount,
  }) async {
    state = true;

    try {
      final response = await ref
          .read(paymentRepositoryProvider)
          .initializePayment(
            billId: billId,
            amount: amount,
          );

      state = false;

      return PaymentInitializeResponse.fromJson(
        response.data["data"],
      );
    } on DioException catch (e) {
      state = false;

      throw Exception(
        e.response?.data["message"] ?? "Unable to initialize payment.",
      );
    } catch (_) {
      state = false;

      throw Exception("Something went wrong.");
    }
  }

  Future<String?> verifyPayment({
      required String reference,
    }) async {

      state = true;

      try {

        await ref.read(paymentRepositoryProvider)
            .verifyPayment(
              reference: reference,
            );

        state = false;

        return null;

      } on DioException catch (e) {

        state = false;

        return e.response?.data["message"];

      } catch (_) {

        state = false;

        return "Unable to verify payment.";

      }
    }
}

final paymentProvider = StateNotifierProvider<PaymentNotifier, bool>((ref) => PaymentNotifier(ref));