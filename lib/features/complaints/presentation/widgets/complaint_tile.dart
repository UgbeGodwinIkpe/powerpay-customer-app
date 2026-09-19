import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/complaint_type.dart';

class ComplaintTile extends StatelessWidget {
  final ComplaintType complaint;
  final bool selected;
  final VoidCallback onTap;

  const ComplaintTile({
    super.key,
    required this.complaint,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected
                ? const Color(0xff16A34A)
                : Colors.grey.shade300,
            width: 1.2,
          ),
        ),
        child: Row(
          children: [

            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: complaint.color.withOpacity(.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                complaint.icon,
                color: complaint.color,
                size: 20,
              ),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Text(
                complaint.title,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            if (selected)
              const Icon(
                Icons.check_circle,
                color: Color(0xff16A34A),
              ),
          ],
        ),
      ),
    );
  }
}