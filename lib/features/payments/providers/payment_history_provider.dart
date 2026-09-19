import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/payment_history.dart';
import '../models/payment_history_state.dart';
import 'payment_provider.dart';

final paymentHistoryProvider = StateNotifierProvider<
    PaymentHistoryNotifier,
    PaymentHistoryState>((ref) {
  return PaymentHistoryNotifier(ref);
});

class PaymentHistoryNotifier
    extends StateNotifier<PaymentHistoryState> {
  PaymentHistoryNotifier(this.ref)
      : super(const PaymentHistoryState());

  final Ref ref;

  Future<void> loadHistory() async {
    state = state.copyWith(
      loading: true,
      error: null,
    );

    try {
      final history =
          await ref.read(paymentRepositoryProvider).paymentHistory();

      state = state.copyWith(
        loading: false,
        payments: history,
      );
    } catch (e) {
      state = state.copyWith(
        loading: false,
        error: "Unable to load payment history.",
      );
    }
  }
}