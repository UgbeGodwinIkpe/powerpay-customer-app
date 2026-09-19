import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AboutTile extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const AboutTile({
    super.key,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(
          title,
          style: GoogleFonts.poppins(),
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}