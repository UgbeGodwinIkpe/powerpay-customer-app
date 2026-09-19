import 'package:flutter/material.dart';

class OnboardingBottomBar extends StatelessWidget {
  final bool isLastPage;
  final VoidCallback onNext;
  final VoidCallback onSkip;

  const OnboardingBottomBar({
    super.key,
    required this.isLastPage,
    required this.onNext,
    required this.onSkip,
  });

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.only(
        left: 24,
        right: 24,
        bottom: 28,
      ),

      child: Row(

        children: [

          GestureDetector(
            onTap: onSkip,

            child: const Text(
              "Skip",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          const Spacer(),

          SizedBox(
            width: 120,
            height: 52,

            child: ElevatedButton(

              onPressed: onNext,

              style: ElevatedButton.styleFrom(

                backgroundColor: const Color(0xff16A34A),

                foregroundColor: Colors.white,

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),

              child: Text(
                isLastPage
                    ? "Get Started"
                    : "Next",
              ),
            ),
          ),
        ],
      ),
    );
  }
}