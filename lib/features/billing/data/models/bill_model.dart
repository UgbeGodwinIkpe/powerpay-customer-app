class BillModel {
  final String month;
  final String dueDate;
  final String amount;
  final bool paid;

  BillModel({
    required this.month,
    required this.dueDate,
    required this.amount,
    required this.paid,
  });
}