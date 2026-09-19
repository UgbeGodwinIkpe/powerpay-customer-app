import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../domain/notification_model.dart';

class NotificationCard extends StatelessWidget {
  final NotificationModel notification;

  const NotificationCard({
    super.key,
    required this.notification,
  });

  Color get color {
    switch (notification.type) {
      case NotificationType.bill:
        return const Color(0xff16A34A);

      case NotificationType.payment:
        return const Color(0xff16A34A);

      case NotificationType.reminder:
        return Colors.orange;

      case NotificationType.outage:
        return Colors.red;
    }
  }

  IconData get icon {
    switch (notification.type) {
      case NotificationType.bill:
        return Icons.verified_user_outlined;

      case NotificationType.payment:
        return Icons.lock_outline;

      case NotificationType.reminder:
        return Icons.warning_amber_outlined;

      case NotificationType.outage:
        return Icons.electrical_services_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(.06),
            blurRadius: 12,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Container(
            height: 46,
            width: 46,
            decoration: BoxDecoration(
              color: color.withOpacity(.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: color,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  notification.title,
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  notification.message,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey.shade700,
                    height: 1.45,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  notification.time,
                  style: GoogleFonts.poppins(
                    color: Colors.grey,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}