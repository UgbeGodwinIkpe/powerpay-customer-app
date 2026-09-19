import 'payment_history.dart';

class PaymentHistoryState {
  final bool loading;
  final String? error;
  final List<PaymentHistory> payments;

  const PaymentHistoryState({
    this.loading = false,
    this.error,
    this.payments = const [],
  });

  PaymentHistoryState copyWith({
    bool? loading,
    String? error,
    List<PaymentHistory>? payments,
  }) {
    return PaymentHistoryState(
      loading: loading ?? this.loading,
      error: error,
      payments: payments ?? this.payments,
    );
  }
}