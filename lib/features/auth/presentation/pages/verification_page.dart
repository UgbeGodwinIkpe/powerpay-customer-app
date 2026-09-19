import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:powerpay/features/auth/presentation/widgets/verify_button.dart';
import 'package:powerpay/features/auth/providers/auth_provider.dart';

import '../widgets/login_button.dart';
import '../widgets/otp_input.dart';

class VerificationPage extends ConsumerStatefulWidget {
  const VerificationPage({super.key});

  @override
  ConsumerState<VerificationPage> createState() => _VerificationPageState();
}

class _VerificationPageState extends ConsumerState<VerificationPage> {

  final List<TextEditingController> controllers = List.generate(6, (_) => TextEditingController());

  final List<FocusNode> nodes = List.generate(6, (_) => FocusNode());
  

  int seconds = 50;

  Timer? timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    timer = Timer.periodic(
      const Duration(seconds: 1),
      (_) {
        if (seconds == 0) {
          timer?.cancel();
        } else {
          setState(() {
            seconds--;
          });
        }
      },
    );
  }

  @override
  void dispose() {
    timer?.cancel();

    for (var c in controllers) {
      c.dispose();
    }

    for (var n in nodes) {
      n.dispose();
    }

    super.dispose();
  }

  String get formatted =>
      "00:${seconds.toString().padLeft(2, '0')}";

  @override
  Widget build(BuildContext context) {
    // final action = GoRouterState.of(context).extra as String?;
    final args = GoRouterState.of(context).extra as Map<String, dynamic>;

    final phone = args["phone"];
    final flow = args["flow"];
    

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              const SizedBox(height: 12),

              IconButton(
                onPressed: () => context.pop(),
                icon: const Icon(Icons.arrow_back_ios_new),
              ),

              const SizedBox(height: 40),

              Text(
                "Verify Your Phone",
                style: GoogleFonts.poppins(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(height: 12),

              RichText(
                text: TextSpan(
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                  ),
                  children: [
                    const TextSpan(
                      text: "Enter the 6-digit code sent to\n",
                    ),
                    TextSpan(
                      text: phone,
                      style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(
                  6,
                  (index) => OTPInput(
                    controller: controllers[index],
                    focusNode: nodes[index],
                    nextFocus: index == 5 ? null : nodes[index + 1],
                  ),
                ),
              ),

              const SizedBox(height: 28),

              Center(
                child: RichText(
                  text: TextSpan(
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                    children: [
                      const TextSpan(text: "Resend code in "),
                      TextSpan(
                        text: formatted,
                        style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                        ),
                      )
                    ],
                  ),
                ),
              ),

              const Spacer(),

              VerifyButton(
                onPressed: () async{
                  final otp = controllers
                      .map((e) => e.text)
                      .join();

                  debugPrint("OTP: $otp");
                  if (otp.length != 6) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Please enter the 6-digit verification code."),
                      ),
                    );

                    return;
                  }

                  // TODO: Verify OTP via Django API
                  final error = await ref.read(authProvider.notifier).verifyOTP(
                        phone: phone,
                        code: otp.trim(),
                  );

                  if (!mounted) return;

                  if (error == null) {
                    
                    if (flow == "activation") {
                      context.push(
                        "/create-password",
                        extra: {
                          "phone": phone,
                          "otp": otp.trim(),
                        },
                      );

                    } else if (flow == "forgot-password") {
                      context.push(
                        "/reset-password",
                        extra: {
                          "phone": phone,
                          "code": otp.trim(),
                        },
                      );
                    } else {
                      context.go("/dashboard");
                    }
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(error)),
                    );
                  }
                },
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}