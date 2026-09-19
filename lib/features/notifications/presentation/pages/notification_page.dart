import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:powerpay/features/dashboard/presentation/widgets/dashboard_bottom_nav.dart';

import '../../data/notification_dummy.dart';
import '../widgets/notification_card.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F9FB),

      bottomNavigationBar: DashboardBottomNav(
        currentIndex: 4,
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
              break;
          }
        },
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
          child: Column(
            children: [

              Row(
                children: [

                  InkWell(
                    onTap: () => context.pop(),
                    child: const Icon(Icons.arrow_back_ios_new),
                  ),

                  const Expanded(
                    child: Center(
                      child: Text(
                        "Notifications",
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),

                  TextButton(
                    onPressed: () {
                      // TODO: Mark all notifications as read
                    },
                    child: const Text(
                      "Mark all as read",
                      style: TextStyle(
                        color: Color(0xff16A34A),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              Expanded(
                child: ListView.builder(
                  itemCount: notifications.length,
                  itemBuilder: (_, index) {
                    return NotificationCard(
                      notification: notifications[index],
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