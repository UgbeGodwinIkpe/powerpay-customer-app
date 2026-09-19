class PaymentReceipt {
  final String receiptNo;
  final String accountNumber;
  final String customerName;
  final String billMonth;
  final double amountPaid;
  final String paymentMethod;
  final String referenceNo;
  final DateTime paymentDate;

  const PaymentReceipt({
    required this.receiptNo,
    required this.accountNumber,
    required this.customerName,
    required this.billMonth,
    required this.amountPaid,
    required this.paymentMethod,
    required this.referenceNo,
    required this.paymentDate,
  });
}