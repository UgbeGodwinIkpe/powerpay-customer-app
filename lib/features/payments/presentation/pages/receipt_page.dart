import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:powerpay/features/payments/domain/entities/payment_receipt.dart';
import 'package:powerpay/features/payments/models/payment_history.dart';

import '../widgets/receipt_row.dart';
// import 'package:printing/printing.dart';
import '../../../../core/services/pdf_service.dart';

class ReceiptPage extends StatelessWidget {
  final PaymentHistory payment;

  const ReceiptPage({
    super.key,
    required this.payment,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F9FB),

      body: SafeArea(
        child: Column(
          children: [

            /// Header
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 16,
              ),
              child: Row(
                children: [

                  InkWell(
                    onTap: () => context.pop(),
                    child: const Icon(Icons.arrow_back_ios_new, size: 20),
                  ),

                  const Expanded(
                    child: Center(
                      child: Text(
                        "Receipt",
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 20),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 18),

                child: Column(
                  children: [

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Colors.grey.shade200,
                        ),
                      ),

                      child: Column(
                        children: [

                          const Icon(
                            Icons.bolt,
                            color: Color(0xff16A34A),
                            size: 34,
                          ),

                          const SizedBox(height: 10),

                          Text(
                            "PowerPay",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            "PAYMENT RECEIPT",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1,
                            ),
                          ),
                          const SizedBox(height: 24),
                          ReceiptRow(
                            title: "Receipt No:",
                            value: payment.transactionReference,
                          ),
                          ReceiptRow(
                            title: "Payment Date:",
                            value: payment.payAt.toString().split(" ").first,
                          ),
                          
                          ReceiptRow(
                            title: "Units Consumed",
                            value: "${payment.bill.unitsConsumed} kWh",
                          ),
                          ReceiptRow(
                            title: "Bill Month:",
                            value: payment.bill.billingPeriod,
                          ),
                          ReceiptRow(
                            title: "Amount Paid:",
                            value: "₦${payment.amount.toStringAsFixed(2)}",
                          ),

                          ReceiptRow(
                            title: "Payment Method:",
                            value: payment.paymentMethod,
                          ),

                          ReceiptRow(
                            title: "Bill No:",
                            value: payment.bill.billNumber,
                          ),
                          ReceiptRow(
                            title: "Payment Status:",
                            value: payment.bill.status,
                          ),
                          const SizedBox(height: 26),

                          Text(
                            "Thank you for using PowerPay!",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w500,
                              color: Colors.grey.shade700,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // const SizedBox(height: 30),

                    Row(
                      children: [

                        Expanded(
                          child: SizedBox(
                            height: 50,
                            child: ElevatedButton.icon(
                              onPressed: () async {
                                final receipt = PaymentReceipt(
                                  receiptNo: payment.transactionReference,
                                  customerName: payment.user.fullName,
                                  accountNumber: payment.user.accountNumber,
                                  discoName: payment.user.discoName,
                                  tariff: payment.user.tariff,
                                  billMonth: payment.bill.billingPeriod,
                                  energyCharge: payment.amount - (((3/100)*payment.amount) - 100),
                                  fixedCharge: 100,
                                  vat: (3/100)*payment.amount,
                                  arrears: 0,
                                  totalAmount: payment.amount,
                                  paymentMethod: payment.paymentMethod,
                                  transactionReference: payment.transactionReference,
                                  paymentDate: payment.payAt,
                                );
                                // final pdf = await PdfService.generateReceipt(
                                //   receiptNo: "PPY-240528-000173",
                                //   paymentDate: "28 May 2026, 10:24 AM",
                                //   accountNumber: "1234 5678 9012",
                                //   customerName: "Godwin Ugbe",
                                //   billMonth: "May 2026",
                                //   amountPaid: "₦18,460.00",
                                //   paymentMethod: "Card",
                                //   referenceNo: "PSK_1234567890",
                                // );

                                // await Printing.layoutPdf(
                                //   onLayout: (format) async => pdf,
                                // );
                                // await PdfService.downloadPdf(pdf);
                                await PdfService.downloadReceipt(receipt);
                                if (context.mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text("Receipt downloaded successfully"),
                                      ),
                                    );
                                }
                              },
                              icon: const Icon(Icons.download),
                              label: const Text("Download"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xff16A34A),
                                foregroundColor: Colors.white,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 14),

                        Expanded(
                          child: SizedBox(
                            height: 50,
                            child: OutlinedButton.icon(
                              onPressed: () {
                                context.go("/dashboard");
                              },
                              icon: const Icon(Icons.home_outlined),
                              label: const Text("Back to Dashboard"),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: const Color(0xff16A34A),
                                side: BorderSide(
                                  color: Colors.grey.shade300,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}