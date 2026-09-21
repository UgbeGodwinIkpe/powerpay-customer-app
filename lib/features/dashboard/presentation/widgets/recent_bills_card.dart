import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:powerpay/features/payments/models/payment_arguments.dart';

import '../../models/dashboard_model.dart';

class RecentBillsCard extends StatelessWidget {
  final List<RecentBill> bills;
  // final int unitsConsumed;
  // final DateTime dueDate;

  const RecentBillsCard({
    super.key,
    required this.bills,
    // required this.unitsConsumed,
    // required this.dueDate,
  });

  @override
  Widget build(BuildContext context) {
    if (bills.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Center(
          child:Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.receipt_long_outlined,
                size: 64,
                color: Colors.grey.shade400,
              ),
              SizedBox(height: 16),
              Text("No bills available"),
            ]
          ) 
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(18),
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
        children: [

          ...bills.take(3).map(
            (bill) => Column(
              children: [

                _BillTile(
                  bill: bill,
                ),

                if (bill != bills.take(3).last)
                  const Divider(),

              ],
            ),
          ),

          const SizedBox(height: 10),

          TextButton(
            onPressed: () {
              context.push("/bills");
            },
            child: const Text("See All Bills"),
          ),
        ],
      ),
    );
  }
}
class _BillTile extends StatelessWidget {
  final RecentBill bill;

  const _BillTile({
    required this.bill,
  });

  @override
  Widget build(BuildContext context) {
    final unpaid = bill.status == "UNPAID";

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              color: const Color(0xffECFDF5),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.electric_bolt,
              color: Color(0xff16A34A),
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [

                Text(
                  _formatBillingPeriod(bill.billingPeriod),
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  "${bill.unitsConsumed} Units",
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  "Due: ${_formatDate(bill.dueDate)}",
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),

                const SizedBox(height: 8),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: unpaid
                        ? Colors.red.shade50
                        : Colors.green.shade50,
                    borderRadius:
                        BorderRadius.circular(30),
                  ),
                  child: Text(
                    bill.status,
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: unpaid
                          ? Colors.red
                          : Colors.green,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Column(
            crossAxisAlignment:
                CrossAxisAlignment.end,
            children: [

              Text(
                "₦${bill.amount.toStringAsFixed(2)}",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                height: 36,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: unpaid
                        ? const Color(0xff16A34A)
                        : Colors.grey.shade200,
                    foregroundColor:
                        unpaid ? Colors.white : Colors.black87,
                    elevation: 0,
                  ),
                  onPressed: () {

                    if (unpaid) {
                      context.push(
                        "/payment",
                        extra: PaymentArguments(
                          billId: bill.id,
                          billNumber: bill.billNumber,
                          amount: bill.amount,
                          balance: bill.balance,
                          billingPeriod: bill.billingPeriod,
                        ),
                      );
                    } else {
                      // context.push(
                      //   "/bill-details",
                      //   extra: bill,
                      // );
                    }
                  },
                  child: Text(
                    unpaid ? "Pay Now" : "Paid",
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatBillingPeriod(String period) {
    final months = [
      "",
      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December"
    ];

    final parts = period.split("-");

    return "${months[int.parse(parts[1])]} ${parts[0]}";
  }

  String _formatDate(DateTime date) {
    final months = [
      "",
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec"
    ];

    return "${date.day} ${months[date.month]}";
  }
}