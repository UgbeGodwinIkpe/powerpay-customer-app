import 'package:powerpay/features/payments/models/payment_user.dart';

import '../../billing/data/models/bill.dart';

class PaymentHistory {
  final String id;
  final String transactionReference;
  final String gateway;
  final String paymentMethod;
  final double amount;
  final String status;
  final DateTime createdAt;
  final DateTime payAt;
  final Bill bill;
  final PaymentUser user;

  PaymentHistory({
    required this.id,
    required this.transactionReference,
    required this.gateway,
    required this.paymentMethod,
    required this.amount,
    required this.status,
    required this.createdAt,
    required this.payAt,
    required this.bill,
    required this.user,
  });

  factory PaymentHistory.fromJson(Map<String, dynamic> json) {
    return PaymentHistory(
      id: json["_id"],
      transactionReference: json["transactionReference"],
      gateway: json["gateway"],
      paymentMethod: json["paymentMethod"],
      amount: (json["amount"] as num).toDouble(),
      status: json["status"],
      createdAt: DateTime.parse(json["createdAt"]),
      payAt: DateTime.parse(json["updatedAt"]),
      bill: Bill.fromJson(json["bill"]),
      user: PaymentUser.fromJson(json["user"]),
    );
  }
}