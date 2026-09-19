import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:powerpay/features/billing/providers/bill_provider.dart';

import '../../data/models/bill_model.dart';
import '../widgets/bill_item.dart';
import '../widgets/bill_tab.dart';
import '../../../dashboard/presentation/widgets/dashboard_bottom_nav.dart';

class BillsPage extends ConsumerStatefulWidget {
  const BillsPage({super.key});

  @override
  ConsumerState<BillsPage> createState() => _BillsPageState();
}

class _BillsPageState extends ConsumerState<BillsPage> {
  bool currentTab = true;
  
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(billProvider.notifier).loadBills();
    });
  }

  // final List<BillModel> bills = [
  //   BillModel(
  //     month: "May 2024",
  //     dueDate: "Due: 28 May 2024",
  //     amount: "₦18,450.00",
  //     paid: false,
  //   ),
  //   BillModel(
  //     month: "Apr 2024",
  //     dueDate: "Due: 28 Apr 2024",
  //     amount: "₦15,200.00",
  //     paid: true,
  //   ),
  //   BillModel(
  //     month: "Mar 2024",
  //     dueDate: "Due: 28 Mar 2024",
  //     amount: "₦14,800.00",
  //     paid: true,
  //   ),
  //   BillModel(
  //     month: "Feb 2024",
  //     dueDate: "Due: 28 Feb 2024",
  //     amount: "₦13,900.00",
  //     paid: true,
  //   ),
  // ];

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      backgroundColor: const Color(0xffF8F9FB),

      appBar: AppBar(
        title: const Text("My Bills", style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: const Color(0xff16A34A),
        elevation: 0,
        leading: IconButton(
          onPressed: () => context.go("/dashboard"),
          icon: const Icon(Icons.arrow_back_ios_new),
          color: Colors.white,)
      ),

      bottomNavigationBar: DashboardBottomNav(
        currentIndex: 1,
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
            context.go('/support');
              break;
            case 4:
              context.go('/profile');
              break;
          }
        },
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [

              const SizedBox(height: 24),

              Row(
                children: [
                  BillTab(
                    title: "Current",
                    selected: currentTab,
                    onTap: () {
                      setState(() => currentTab = true);
                    },
                  ),
                  const SizedBox(width: 10),
                  BillTab(
                    title: "History",
                    selected: !currentTab,
                    onTap: () {
                      setState(() => currentTab = false);
                    },
                  ),
                ],
              ),

              const SizedBox(height: 24),

              Expanded(
                child: ref.watch(billProvider).when(
                  loading: () => const Center(
                    child: CircularProgressIndicator(),
                  ),

                  error: (e, _) => Center(
                    child: Text(e.toString()),
                  ),

                  data: (allBills) {
                    final bills = currentTab
                        ? allBills.where((b) => !b.isPaid).toList()
                        : allBills.where((b) => b.isPaid).toList();

                    // No bills available for the selected tab
                    if (bills.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.receipt_long_outlined,
                              size: 64,
                              color: Colors.grey.shade400,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              currentTab
                                  ? "No Current Bill Available"
                                  : "No Bill History Available",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey.shade600,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              currentTab
                                  ? "You don't have any outstanding bills at the moment."
                                  : "Your paid bills will appear here.",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey.shade500,
                              ),
                            ),
                          ],
                        ),
                      );
                    }

                    return ListView.builder(
                      itemCount: bills.length,
                      itemBuilder: (_, index) {
                        return BillItem(
                          bill: bills[index],
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}