class DashboardModel {
  final Customer customer;
  final double outstandingBalance;
  final int outstandingBills;
  final LastPayment? lastPayment;
  final List<RecentBill> recentBills;


  DashboardModel({
    required this.customer,
    required this.outstandingBalance,
    required this.outstandingBills,
    this.lastPayment,
    required this.recentBills,
  });

  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    return DashboardModel(
      customer: Customer.fromJson(json["customer"]),
      outstandingBalance:
          (json["outstandingBalance"] as num).toDouble(),
      outstandingBills: json["outstandingBills"] ?? 0,
      lastPayment: json["lastPayment"] != null
          ? LastPayment.fromJson(json["lastPayment"])
          : null,
      recentBills: (json["recentBills"] as List<dynamic>? ?? [])
          .map((e) => RecentBill.fromJson(e))
          .toList(),
    );
  }
}

class Customer {
  final String fullName;
  final String accountNumber;
  final String phone;

  Customer({
    required this.fullName,
    required this.accountNumber,
    required this.phone,
  });

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      fullName: json["fullName"] ?? "",
      accountNumber: json["accountNumber"] ?? "",
      phone: json["phone"] ?? "",
    );
  }
}

class LastPayment {
  final double amount;
  final DateTime paidAt;

  LastPayment({
    required this.amount,
    required this.paidAt,
  });

  factory LastPayment.fromJson(Map<String, dynamic> json) {
    return LastPayment(
      amount: (json["amount"] as num).toDouble(),
      paidAt: DateTime.parse(json["paidAt"] ?? json["createdAt"]),
    );
  }
}

class RecentBill {
  final String id;
  final String billNumber;
  final String billingPeriod;
  final double amount;
  final double balance;
  final String status;
  final int unitsConsumed;
  final DateTime dueDate;

  RecentBill({
    required this.id,
    required this.billNumber,
    required this.billingPeriod,
    required this.amount,
    required this.balance,
    required this.status,
    required this.unitsConsumed,
    required this.dueDate,
  });

  factory RecentBill.fromJson(Map<String, dynamic> json) {
    return RecentBill(
      id: json["_id"] ?? "",
      billNumber: json["billNumber"] ?? "",
      billingPeriod: json["billingPeriod"] ?? "",
      amount: (json["amount"] as num).toDouble(),
      balance: (json["balance"] as num).toDouble(),
      status: json["status"] ?? "",
      unitsConsumed: json["unitsConsumed"] ?? 0,
      dueDate: DateTime.parse(json["dueDate"]),
    );
  }
}