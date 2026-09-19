import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:powerpay/features/billing/data/models/bill.dart';

import '../data/bill_repository.dart';
import '../data/models/bill_model.dart';

final billRepositoryProvider = Provider(
  (_) => BillRepository(),
);

final billProvider =
    StateNotifierProvider<BillNotifier, AsyncValue<List<Bill>>>(
  (ref) => BillNotifier(ref),
);

class BillNotifier extends StateNotifier<AsyncValue<List<Bill>>> {
  BillNotifier(this.ref)
      : super(const AsyncLoading());

  final Ref ref;

  Future<void> loadBills() async {
    try {
      final response =
          await ref.read(billRepositoryProvider).getBills();

      final bills = (response.data["data"] as List)
          .map((e) => Bill.fromJson(e))
          .toList();

      state = AsyncData(bills);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }
}