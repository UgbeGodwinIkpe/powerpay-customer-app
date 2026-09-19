import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:powerpay/features/auth/presentation/widgets/create_password_button.dart';
import 'package:powerpay/features/auth/providers/auth_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../widgets/auth_textfield.dart';
// import '../widgets/login_button.dart';
import '../widgets/social_button.dart';

import '../../data/auth_repository.dart';

class CreatePasswordPage extends ConsumerStatefulWidget {
  const CreatePasswordPage({super.key});

  @override
  ConsumerState<CreatePasswordPage> createState() => _CreatePasswordPageState();
}

class _CreatePasswordPageState extends  ConsumerState<CreatePasswordPage> {
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    confirmPasswordController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final args = GoRouterState.of(context).extra as Map<String, dynamic>;

    final phone = args["phone"];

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
                "Set Up Password",
                style: GoogleFonts.poppins(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xff161616),
                ),
              ),

              const SizedBox(height: 6),

              Text(
                "Create Password",
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: const Color(0xff6B7280),
                ),
              ),

              const SizedBox(height: 35),

              AuthTextField(
                hint: "Create Password",
                controller: passwordController,
                isPassword: true,
              ),

              const SizedBox(height: 18),

              AuthTextField(
                hint: "Confirm Password",
                controller: confirmPasswordController,
                isPassword: true,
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
                    "Need help?",
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xff16A34A),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              CreatePasswordButton(
                onPressed: () async {
                  if (passwordController.text.length < 6) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Password must be at least 6 characters."),
                      ),
                    );

                    return;
                  }
                  else if (passwordController.text != confirmPasswordController.text) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Passwords do not match."),
                      ),
                    );

                    return;
                  }
                  final error = await ref.read(authProvider.notifier).createPassword(
                    phone: phone,
                    password: passwordController.text.trim(),
                  );

                  if (!mounted) return;

                  if (error == null) {
                    context.go('/password-created-success');
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(error)),
                    );
                  }
                }
              ),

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

            ],
          ),
        ),
      ),
    );
  }
}