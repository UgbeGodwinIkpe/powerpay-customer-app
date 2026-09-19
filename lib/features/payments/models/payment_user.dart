class PaymentUser {
  final String fullName;
  final String accountNumber;
  final String meterNumber;
  final String tariff;
  final String discoName;
  final String email;

  const PaymentUser({
    required this.fullName,
    required this.accountNumber,
    required this.meterNumber,
    required this.tariff,
    required this.discoName,
    required this.email,
  });

  factory PaymentUser.fromJson(Map<String, dynamic> json) {
    return PaymentUser(
      fullName: json["fullName"] ?? "",
      accountNumber: json["accountNumber"] ?? "",
      meterNumber: json["meterNumber"] ?? "",
      tariff: json["tariff"] ?? "",
      discoName: json["discoName"] ?? "",
      email: json["email"] ?? "",
    );
  }
}