import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:powerpay/features/auth/providers/auth_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../widgets/auth_textfield.dart';
import '../widgets/login_button.dart';
import '../widgets/social_button.dart';

import '../../data/auth_repository.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends  ConsumerState<LoginPage> {
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    phoneController.dispose();
    passwordController.dispose();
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
                "Welcome Back!",
                style: GoogleFonts.poppins(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xff161616),
                ),
              ),

              const SizedBox(height: 6),

              Text(
                "Login to your account",
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: const Color(0xff6B7280),
                ),
              ),

              const SizedBox(height: 35),

              AuthTextField(
                hint: "Phone Number",
                controller: phoneController,
                keyboardType: TextInputType.phone,
              ),

              const SizedBox(height: 18),

              AuthTextField(
                hint: "Password",
                controller: passwordController,
                isPassword: true,
              ),

              const SizedBox(height: 12),

              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: () {
                    context.push(
                      '/forgot-password',
                    );
                  },
                  child: Text(
                    "Forgot Password?",
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xff16A34A),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              LoginButton(
               
                onPressed: () async {
                  
                  final error = await ref.read(authProvider.notifier).login(
                    phoneNumber: phoneController.text.trim(),
                    password: passwordController.text.trim(),
                  );

                  if (!mounted) return;

                  if (error == null) {
                    context.go('/dashboard');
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