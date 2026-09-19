class Bill {
  final String id;
  final String billNumber;
  final String billingPeriod;
  final double amount;
  final double amountPaid;
  final double balance;
  final int unitsConsumed;
  final String status;
  final String billType;
  final String currency;
  final DateTime dueDate;
  final DateTime? paymentDate;

  Bill({
    required this.id,
    required this.billNumber,
    required this.billingPeriod,
    required this.amount,
    required this.amountPaid,
    required this.balance,
    required this.unitsConsumed,
    required this.status,
    required this.billType,
    required this.currency,
    required this.dueDate,
    this.paymentDate,
  });

  factory Bill.fromJson(Map<String, dynamic> json) {
    return Bill(
      id: json["_id"],
      billNumber: json["billNumber"],
      billingPeriod: json["billingPeriod"],
      amount: (json["amount"] as num).toDouble(),
      amountPaid: (json["amountPaid"] as num).toDouble(),
      balance: (json["balance"] as num).toDouble(),
      unitsConsumed: json["unitsConsumed"],
      status: json["status"],
      billType: json["billType"],
      currency: json["currency"],
      dueDate: DateTime.parse(json["dueDate"]),
      paymentDate: json["paymentDate"] == null
          ? null
          : DateTime.parse(json["paymentDate"]),
    );
  }

  bool get isPaid => status == "PAID";

  bool get isUnpaid => status == "UNPAID";

  bool get isPartial => status == "PARTIAL";
}