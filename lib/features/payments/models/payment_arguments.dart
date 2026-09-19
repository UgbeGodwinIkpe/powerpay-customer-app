class PaymentArguments {
  final String billId;
  final String billNumber;
  final double amount;
  final double balance;
  final String billingPeriod;

  const PaymentArguments({
    required this.billId,
    required this.billNumber,
    required this.amount,
    required this.balance,
    required this.billingPeriod,
  });
}