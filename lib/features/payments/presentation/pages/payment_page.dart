import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:powerpay/features/payments/models/payment_arguments.dart';
import 'package:powerpay/features/payments/providers/payment_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';
import '../widgets/payment_method_tile.dart';

class PaymentPage extends ConsumerWidget {
  // const PaymentPage({super.key});
  final PaymentArguments arguments;

  const PaymentPage({
    super.key,
    required this.arguments,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F9FB),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              /// Header
              Row(
                children: [

                  InkWell(
                    onTap: () => context.pop(),
                    child: const Icon(Icons.arrow_back_ios_new),
                  ),

                  const Expanded(
                    child: Center(
                      child: Text(
                        "Make Payment",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 24),
                ],
              ),

              const SizedBox(height: 24),

              /// Bill Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: Colors.grey.shade200,
                  ),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    Text(
                      "${arguments.billingPeriod} Bill",
                      style: GoogleFonts.poppins(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      "₦${arguments.balance.toStringAsFixed(2)}",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold,
                        fontSize: 30,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              Text(
                "Select Payment Method",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 16),

              Expanded(
                child: ListView(
                  children: [

                    PaymentMethodTile(
                      icon: Icons.credit_card,
                      title: "Card (Debit/Credit)",
                      onTap: () {},
                    ),

                    PaymentMethodTile(
                      icon: Icons.account_balance,
                      title: "Bank Transfer",
                      onTap: () {},
                    ),

                    PaymentMethodTile(
                      icon: Icons.phone_android,
                      title: "USSD",
                      onTap: () {},
                    ),

                    PaymentMethodTile(
                      icon: Icons.account_balance_wallet_outlined,
                      title: "Wallet",
                      subtitle: "Opay, PalmPay, Moniepoint...",
                      onTap: () {},
                    ),

                    PaymentMethodTile(
                      icon: Icons.more_horiz,
                      title: "More Options",
                      onTap: () {},
                    ),
                  ],
                ),
              ),

              Text(
                "Total Payable",
                style: GoogleFonts.poppins(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                "₦${arguments.balance.toStringAsFixed(2)}",
                style: GoogleFonts.poppins(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

              SizedBox(
                width: double.infinity,
                height: 52,

                child: ElevatedButton(
                  onPressed: () async{
                    try {
                      final payment = await ref
                          .read(paymentProvider.notifier)
                          .initializePayment(
                            billId: arguments.billId,
                            amount: arguments.balance,
                          );

                      if (payment == null) return;
                      if (kIsWeb) {
                          await launchUrl(
                            Uri.parse(payment.authorizationUrl),
                            webOnlyWindowName: "_self",
                          );
                      } else {
                          context.push(
                            "/paystack",
                            extra: payment,
                          );
                      }
                      // context.push(
                      //   "/paystack",
                      //   extra: payment,
                      // );
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(e.toString())),
                      );
                    }
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff16A34A),
                    elevation: 0,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),

                  child: Text(
                    "Proceed to Pay",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}