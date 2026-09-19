import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../data/onboarding_data.dart';
import '../widgets/onboarding_content.dart';
import '../widgets/page_indicator.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  late final PageController _controller;

  int currentIndex = 0;

  @override
  void initState() {
    _controller = PageController();
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void nextPage() {
    if (currentIndex == onboardingPages.length - 1) {
      context.go('/login');
      return;
    }

    _controller.nextPage(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  void skip() {
    _controller.animateToPage(
      onboardingPages.length - 1,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Stack(
          children: [

            /// Pages
            PageView.builder(
              controller: _controller,

              itemCount: onboardingPages.length,

              onPageChanged: (index) {
                setState(() {
                  currentIndex = index;
                });
              },

              itemBuilder: (_, index) {
                return OnboardingContent(
                  page: onboardingPages[index],
                );
              },
            ),

            /// Bottom Navigation
            Positioned(
              left: 24,
              right: 24,
              bottom: 30,

              child: Row(

                children: [

                  GestureDetector(
                    onTap: skip,

                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 250),
                      opacity: currentIndex == onboardingPages.length - 1 ? 0 : 1,

                      child: const Text(
                        "Skip",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),

                  const Spacer(),

                  AppPageIndicator(
                    controller: _controller,
                    count: onboardingPages.length,
                  ),

                  const Spacer(),

                  SizedBox(
                    width: 94,
                    height: 44,

                    child: ElevatedButton(

                      onPressed: nextPage,

                      style: ElevatedButton.styleFrom(

                        elevation: 0,

                        backgroundColor: const Color(0xff16A34A),

                        foregroundColor: Colors.white,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),

                      child: Text(
                        currentIndex == onboardingPages.length - 1
                            ? "Start"
                            : "Next",

                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}