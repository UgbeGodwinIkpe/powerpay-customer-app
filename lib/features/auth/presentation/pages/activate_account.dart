import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:powerpay/features/auth/presentation/widgets/activate_account_button.dart';
import 'package:powerpay/features/auth/providers/auth_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../widgets/auth_textfield.dart';
import '../widgets/social_button.dart';

import '../../data/auth_repository.dart';

class AccountActivationPage extends ConsumerStatefulWidget {
  const AccountActivationPage({super.key});

  @override
  ConsumerState<AccountActivationPage> createState() => _AccountActivationPageState();
}

class _AccountActivationPageState extends  ConsumerState<AccountActivationPage> {
  final TextEditingController accountController = TextEditingController();
  final TextEditingController meterController = TextEditingController();

  @override
  void dispose() {
    accountController.dispose();
    meterController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              const SizedBox(height: 70),

              Text(
                "Account Activation!",
                style: GoogleFonts.poppins(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xff161616),
                ),
              ),

              const SizedBox(height: 6),

              Text(
                "New Customer Account Activation",
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: const Color(0xff6B7280),
                ),
              ),

              const SizedBox(height: 35),

              AuthTextField(
                hint: "Account Number",
                controller: accountController,
                keyboardType: TextInputType.phone,
              ),

              const SizedBox(height: 18),

              AuthTextField(
                hint: "Meter Number",
                controller: meterController,
                keyboardType: TextInputType.phone,

              ),

              const SizedBox(height: 12),

              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: () {
                    // context.push(
                    //   '/forgot-password',
                    // );
                  },
                  child: Text(
                    "Don't know your meter details?\nContact Support",
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xff16A34A),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              ActivateAccountButton(
                // onPressed: () {
                //   context.push(
                //     '/verification',
                //     extra: 'login',
                //   );
                // },
                onPressed: () async {
                  final result =await ref.read(authProvider.notifier).activateAccount(
                            accountNumber:
                                accountController.text.trim(),
                            meterNumber:
                                meterController.text.trim(),
                        );

                  if (!mounted) return;

                  if (result.isSuccess) {

                    context.push(
                      "/verification",
                      extra: {
                        "flow": "activation",
                        "phone": result.phone,
                      },
                    );

                  } else {

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(result.error!),
                      ),
                    );

                  }

                }),

              const SizedBox(height: 35),

              Row(
                children: [

                  const Expanded(child: Divider()),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      "or continue with",
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ),

                  const Expanded(child: Divider()),
                ],
              ),

              const SizedBox(height: 24),

              Row(
                children: [

                  SocialButton(
                    image: "assets/icons/google.png",
                    text: "Google",
                    onTap: () {},
                  ),

                  const SizedBox(width: 14),

                  SocialButton(
                    image: "assets/icons/apple.png",
                    text: "Apple",
                    onTap: () {},
                  ),
                ],
              ),

              const SizedBox(height: 70),

              Center(
                child: RichText(
                  text: TextSpan(
                    style: GoogleFonts.poppins(
                      color: Colors.black,
                      fontSize: 13,
                    ),
                    children: [

                      const TextSpan(
                        text: "Don't have an account? ",
                      ),

                      WidgetSpan(
                        alignment: PlaceholderAlignment.middle,
                        child: GestureDetector(
                          onTap: () {
                            context.push('/register');
                          },
                          child: Text(
                            "Activate Account",
                            style: GoogleFonts.poppins(
                              color: const Color(0xff16A34A),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}