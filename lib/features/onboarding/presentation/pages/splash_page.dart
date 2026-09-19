import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:powerpay/features/auth/providers/auth_provider.dart';

class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage>{

  
  Future<void> _initialize() async {
    await ref.read(authProvider.notifier).checkAuth();

    if (!mounted) return;

    final auth = ref.read(authProvider);
    print(auth.isAuthenticated);

    if (auth.isAuthenticated) {
      context.go('/dashboard');
    } else {
      context.go('/onboarding');
    }
  }

 @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initialize();
    });
    // _initialize();
  }

  // @override
  // void dispose() {
  //   _controller.dispose();
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [
      
            const Spacer(),
      
            Image.asset(
              "assets/images/logo.png",
              width: 90,
            ),
      
            const SizedBox(height: 20),
      
            const Text(
              "PowerPay",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color(0xff065F46),
              ),
            ),
      
            const SizedBox(height: 8),
      
            const Text(
              "Smarter. Easier. Reliable.",
              style: TextStyle(
                fontSize: 16,
                color: Colors.black54,
              ),
            ),
      
            const Spacer(),
      
            Expanded(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Image.asset(
                  "assets/images/splash_bg.png",
                  width: double.infinity,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 18),
      
            SizedBox(
              width: 90,
              child: LinearProgressIndicator(
                minHeight: 4,
                borderRadius: BorderRadius.circular(20),
                color: Color(0xff16A34A),
                backgroundColor: Color(0xffD1FAE5),
              ),
            ),
      
            const SizedBox(height: 40),
      
          ],
        ),
      ),
    );
  }
}