class PaymentReceipt {
  final String receiptNo;
  final String customerName;
  final String accountNumber;
  final String discoName;
  final String tariff;
  final String billMonth;

  final double energyCharge;
  final double fixedCharge;
  final double vat;
  final double arrears;
  final double totalAmount;

  final String paymentMethod;
  final String transactionReference;

  final DateTime paymentDate;

  const PaymentReceipt({
    required this.receiptNo,
    required this.customerName,
    required this.accountNumber,
    required this.discoName,
    required this.tariff,
    required this.billMonth,
    required this.energyCharge,
    required this.fixedCharge,
    required this.vat,
    required this.arrears,
    required this.totalAmount,
    required this.paymentMethod,
    required this.transactionReference,
    required this.paymentDate,
  });
}