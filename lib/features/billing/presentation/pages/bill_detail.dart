import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:powerpay/features/billing/data/models/bill.dart';
import 'package:powerpay/features/payments/models/payment_arguments.dart';

class BillDetailPage extends StatelessWidget {
  final Bill bill;

  const BillDetailPage({
    super.key,
    required this.bill,
  });

  String formatCurrency(num value) {
    final formatter = NumberFormat.currency(
      locale: "en_NG",
      symbol: "₦",
      decimalDigits: 2,
    );

    return formatter.format(value);
  }

  String formatDate(DateTime date) {
    return DateFormat("dd MMM yyyy").format(date);
  }

  Color getStatusColor() {
    switch (bill.status.toUpperCase()) {
      case "PAID":
        return Colors.green;

      case "PARTIAL":
        return Colors.orange;

      default:
        return Colors.red;
    }
  }

  Widget detailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              color: Colors.grey.shade600,
            ),
          ),
          const Spacer(),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = getStatusColor();

    return Scaffold(
      backgroundColor: const Color(0xffF8F9FB),

      appBar: AppBar(
        title: const Text("Bill Details", style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: const Color(0xff16A34A),
        elevation: 0,
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_ios_new),
          color: Colors.white,)
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            /// Header Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),

                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(.08),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Text(
                    bill.billingPeriod,
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    formatCurrency(bill.balance),
                    style: GoogleFonts.poppins(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),

                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(.12),
                      borderRadius: BorderRadius.circular(30),
                    ),

                    child: Text(
                      bill.status,
                      style: GoogleFonts.poppins(
                        color: statusColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            Text(
              "Bill Information",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                fontSize: 17,
              ),
            ),

            const SizedBox(height: 18),

            Container(
              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),

              child: Column(
                children: [

                  detailRow(
                    "Bill Number",
                    bill.billNumber,
                  ),

                  const Divider(),

                  detailRow(
                    "Bill Type",
                    bill.billType,
                  ),

                  const Divider(),

                  detailRow(
                    "Billing Period",
                    bill.billingPeriod,
                  ),

                  const Divider(),

                  detailRow(
                    "Units Consumed",
                    "${bill.unitsConsumed} kWh",
                  ),

                  const Divider(),

                  detailRow(
                    "Amount",
                    formatCurrency(bill.amount),
                  ),

                  const Divider(),

                  detailRow(
                    "Amount Paid",
                    formatCurrency(bill.amountPaid),
                  ),

                  const Divider(),

                  detailRow(
                    "Outstanding",
                    formatCurrency(bill.balance),
                  ),

                  const Divider(),

                  detailRow(
                    "Due Date",
                    formatDate(bill.dueDate),
                  ),

                  if (bill.paymentDate != null) ...[
                    const Divider(),

                    detailRow(
                      "Payment Date",
                      formatDate(bill.paymentDate!),
                    ),
                  ],

                  // if (bill.paymentReference != null) ...[
                  //   const Divider(),

                  //   detailRow(
                  //     "Reference",
                  //     bill.paymentReference!,
                  //   ),
                  // ],
                ],
              ),
            ),

            const SizedBox(height: 30),

            if (bill.balance > 0)
              SizedBox(
                width: double.infinity,
                height: 52,

                child: ElevatedButton(
                  onPressed: () {

                    context.push(
                      "/payment",
                      extra: PaymentArguments(
                        billId: bill.id,
                        billNumber:bill.billNumber,
                        amount:bill.amount,
                        balance: bill.balance,
                        billingPeriod: bill.billingPeriod,
                      ),
                    );

                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff16A34A),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),

                  child: Text(
                    "Pay Now",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              )
            else
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),

                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),

                child: Center(
                  child: Text(
                    "This bill has been fully paid.",
                    style: GoogleFonts.poppins(
                      color: Colors.green,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}