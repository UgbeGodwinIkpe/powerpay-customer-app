import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class AppPageIndicator extends StatelessWidget {
  final PageController controller;
  final int count;

  const AppPageIndicator({
    super.key,
    required this.controller,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return SmoothPageIndicator(
      controller: controller,
      count: count,

      effect: ExpandingDotsEffect(
        activeDotColor: const Color(0xff16A34A),
        dotColor: Colors.grey.shade300,
        dotHeight: 8,
        dotWidth: 8,
        expansionFactor: 2.8,
        spacing: 6,
        radius: 20,
      ),
    );
  }
}