import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../models/onboarding_model.dart';

class OnboardingContent extends StatelessWidget {
  final OnboardingModel page;

  const OnboardingContent({
    super.key,
    required this.page,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Top spacing
            const SizedBox(height: 55),

            // Title
            SizedBox(
              width: size.width * .75,
              child: Text(
                page.title,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xff161616),
                  height: 1.35,
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Description
            SizedBox(
              width: size.width * .78,
              child: Text(
                page.description,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  color: const Color(0xff6B7280),
                  fontWeight: FontWeight.w400,
                  height: 1.7,
                  textStyle: TextStyle()
                ),
              ),
            ),

            // Space before illustration
            const SizedBox(height: 35),

            // Illustration
            Expanded(
              child: Center(
                child: SvgPicture.asset(
                  page.image,
                  width: size.width * .72,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            // Bottom spacing for navigation bar
            const SizedBox(height: 95),
          ],
        ),
      ),
    );
  }
}