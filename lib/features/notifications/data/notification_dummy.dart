import '../domain/notification_model.dart';

final notifications = [

  NotificationModel(
    title: "New Bill Available",
    message: "Your May 2026 bill of ₦18,450.00 is now available.",
    time: "2 mins ago",
    type: NotificationType.bill,
  ),

  NotificationModel(
    title: "Payment Successful",
    message: "Your payment of ₦18,450.00 was successful.",
    time: "10:24 AM",
    type: NotificationType.payment,
  ),

  NotificationModel(
    title: "Payment Reminder",
    message: "Your bill of ₦18,450.00 is due on 28 May 2026.",
    time: "Yesterday",
    type: NotificationType.reminder,
  ),

  NotificationModel(
    title: "Power Outage",
    message: "There is a planned outage in your area on 30 May 2026.",
    time: "2 days ago",
    type: NotificationType.outage,
  ),
];