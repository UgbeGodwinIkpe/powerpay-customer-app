import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:powerpay/core/utils/greeting.dart';
import 'package:powerpay/features/dashboard/presentation/widgets/recent_bills_card.dart';
import 'package:powerpay/features/payments/models/payment_arguments.dart';

import '../../providers/dashboard_provider.dart';
import '../widgets/bill_card.dart';
import '../widgets/dashboard_bottom_nav.dart';
import '../widgets/dashboard_header.dart';
import '../widgets/quick_action_card.dart';
import '../widgets/summary_card.dart';

class DashboardPage extends ConsumerStatefulWidget {
  const DashboardPage({super.key});

  @override
  ConsumerState<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends ConsumerState<DashboardPage> {
  int currentIndex = 0;
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(dashboardProvider.notifier).loadDashboard();
    });
  }

  @override
  Widget build(BuildContext context) {
    final dashboard = ref.watch(dashboardProvider);
    
    return Scaffold(
      backgroundColor: const Color(0xffF7F8FA),

      bottomNavigationBar: DashboardBottomNav(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });

          // TODO:
          // Navigate to Bills
          // Payments
          // Support
          // More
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

      body: Stack(
      clipBehavior: Clip.none,
      children: [
          /// Green Header
          DashboardHeader(
            greeting: getGreeting(),
            userName: dashboard?.customer.fullName ?? "Loading...",
          ),

          /// Body
          RefreshIndicator(
            color: const Color(0xff16A34A),
            onRefresh: () async {
              await ref
                  .read(dashboardProvider.notifier)
                  .loadDashboard();
            },
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20,90, 20, 20),
              // padding: const EdgeInsets.fromLTRB(20, 220, 20, 20),
                        
              child: Column(
                children: [
                  /// Outstanding Bill Card
                  BillCard(
                    amount: "₦${dashboard?.outstandingBalance.toStringAsFixed(2) ?? "0.00"}",
                    dueDate: "See Bills",
                    onPay: () {
                      // TODO
                      // print(dashboard?.outstandingBalance);
                      if(dashboard?.outstandingBalance != 0){
                        context.push("/bills");
                      }else{
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("You have no outstanding bills."),
                          ),
                        );
                      }
                    },
                    btnText: (dashboard?.outstandingBalance ?? 0) > 0
                            ? "Pay Now"
                            : "No Outstanding Bill",
                  ),
                        
                  const SizedBox(height: 28),
                        
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Quick Actions",
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                        
                  const SizedBox(height: 18),
                        
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      QuickActionCard(
                        icon: Icons.receipt_long_outlined,
                        title: "View Bills",
                        onTap: () {
                          context.push('/bills');
                        },
                      ),
                      QuickActionCard(
                        icon: Icons.payments_outlined,
                        title: "Pay Bills",
                        onTap: () {
                          context.push('/bills');
                        },
                      ),
                      QuickActionCard(
                        icon: Icons.report_problem_outlined,
                        title: "Report Fault",
                        onTap: () {context.push('/report-complaint');},
                      ),
                      QuickActionCard(
                        icon: Icons.history,
                        title: "History",
                        onTap: () {
                          context.push('/payment-history');
                        },
                      ),
                      QuickActionCard(
                        icon: Icons.feedback_outlined,
                        title: "Complaints",
                        onTap: () {
                          context.push('/my-complaints');
                        },
                      ),
                    ],
                  ),
                        
                  const SizedBox(height: 30),
                        
                  // Align(
                  //   alignment: Alignment.centerLeft,
                  //   child: Text(
                  //     "Summary",
                  //     style: Theme.of(context).textTheme.titleMedium,
                  //   ),
                  // ),
                        
                  // const SizedBox(height: 15),
                        
                  // const SummaryCard(),
                        
                  // const SizedBox(height: 30),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Recent Bills",
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
            
                  const SizedBox(height: 15),
            
                  RecentBillsCard(
                    bills: dashboard?.recentBills ?? [],
                  ),
            
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
          Positioned(
            top: 26,
            right: 24,
            child: GestureDetector(
              onTap: () {
                context.push('/notifications');
              },
              child: Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.notifications_none_rounded,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}