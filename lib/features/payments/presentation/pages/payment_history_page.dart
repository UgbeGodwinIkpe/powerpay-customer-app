import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../dashboard/presentation/widgets/dashboard_bottom_nav.dart';
import '../../providers/payment_history_provider.dart';
import '../widgets/payment_history_item.dart';

class PaymentHistoryPage extends ConsumerStatefulWidget {
  const PaymentHistoryPage({super.key});

  @override
  ConsumerState<PaymentHistoryPage> createState() =>
      _PaymentHistoryPageState();
}

class _PaymentHistoryPageState
    extends ConsumerState<PaymentHistoryPage> {

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(paymentHistoryProvider.notifier).loadHistory();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(paymentHistoryProvider);

    return Scaffold(
      backgroundColor: const Color(0xffF8F9FB),

      appBar: AppBar(
        title: const Text(
          "Payment History",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xff16A34A),
        elevation: 0,
        leading: IconButton(
          onPressed: () => context.go("/dashboard"),
          icon: const Icon(Icons.arrow_back_ios_new),
          color: Colors.white,
        ),
      ),

      bottomNavigationBar: DashboardBottomNav(
        currentIndex: 2,
        onTap: (index) {
          switch (index) {
            case 0:
              context.go('/dashboard');
              break;
            case 1:
              context.go('/bills');
              break;
            case 2:
              context.go('/payment-history');
              break;
            case 3:
              // context.go('/support');
              break;
            case 4:
              context.go('/profile');
              break;
          }
        },
      ),

      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            await ref
                .read(paymentHistoryProvider.notifier)
                .loadHistory();
          },
          child: Builder(
            builder: (_) {
              if (state.loading) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }

              if (state.error != null) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(state.error!),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          ref
                              .read(paymentHistoryProvider.notifier)
                              .loadHistory();
                        },
                        child: const Text("Retry"),
                      ),
                    ],
                  ),
                );
              }

              if (state.payments.isEmpty) {
                return const Center(
                  child: Text("No payment history yet."),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
                itemCount: state.payments.length,
                itemBuilder: (context, index) {
                  final payment = state.payments[index];

                  return PaymentHistoryItem(
                    month: payment.bill.billingPeriod,
                    amount:
                        "₦${payment.amount.toStringAsFixed(2)}",
                    date: payment.createdAt
                        .toString()
                        .split(" ")
                        .first,
                    status: payment.status,
                    onTap: () {
                      // TODO: Receipt page
                      context.push(
                        "/receipt",
                        extra: payment,
                      );
                    },
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}