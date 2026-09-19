class PaymentInitializeResponse {
  final String authorizationUrl;
  final String reference;
  final double amount;

  const PaymentInitializeResponse({
    required this.authorizationUrl,
    required this.reference,
    required this.amount,
  });

  factory PaymentInitializeResponse.fromJson(
      Map<String, dynamic> json) {
    return PaymentInitializeResponse(
      authorizationUrl: json["authorizationUrl"],
      reference: json["reference"],
      amount: (json["amount"] as num).toDouble(),
    );
  }
}