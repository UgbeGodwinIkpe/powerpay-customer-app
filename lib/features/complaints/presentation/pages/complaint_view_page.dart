import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class ComplaintViewPage extends StatelessWidget {
  const ComplaintViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryGreen = Color(0xff16A34A);

    return Scaffold(
      backgroundColor: const Color(0xffF7F8FA),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Complaint Details",
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () => context.pop(),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            _buildComplaintCard(),

            const SizedBox(height: 20),

            _buildStatusCard(primaryGreen),

            const SizedBox(height: 20),

            _buildTimeline(),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryGreen,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  context.go('/dashboard');
                },
                child: Text(
                  "Back to Dashboard",
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildComplaintCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          _item("Complaint ID", "COMP-2024-000123"),

          const SizedBox(height: 14),

          _item("Complaint Type", "No Power"),

          const SizedBox(height: 14),

          _item(
            "Description",
            "No electricity supply in my area for over 48 hours.",
          ),

          const SizedBox(height: 14),

          _item("Submitted", "28 May 2024"),
        ],
      ),
    );
  }

  Widget _buildStatusCard(Color green) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: green.withOpacity(.08),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [

          const Icon(
            Icons.engineering,
            size: 42,
            color: Color(0xff16A34A),
          ),

          const SizedBox(height: 10),

          Text(
            "Current Status",
            style: GoogleFonts.poppins(
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            "In Progress",
            style: GoogleFonts.poppins(
              color: green,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            "Our technical team is working on your complaint.",
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 13,
            ),
          )
        ],
      ),
    );
  }

  Widget _buildTimeline() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text(
            "Progress Timeline",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 20),

          _timelineItem(
            "Complaint Submitted",
            "28 May 2024 - 09:42 AM",
            Colors.green,
          ),

          _timelineItem(
            "Assigned to Technical Team",
            "28 May 2024 - 11:10 AM",
            Colors.green,
          ),

          _timelineItem(
            "Engineer En Route",
            "Pending",
            Colors.orange,
          ),
        ],
      ),
    );
  }

  Widget _timelineItem(
      String title,
      String subtitle,
      Color color,
      ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Column(
            children: [
              CircleAvatar(
                radius: 6,
                backgroundColor: color,
              ),
              Container(
                width: 2,
                height: 42,
                color: Colors.grey.shade300,
              ),
            ],
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  subtitle,
                  style: GoogleFonts.poppins(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _item(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Text(
          title,
          style: GoogleFonts.poppins(
            color: Colors.grey,
            fontSize: 12,
          ),
        ),

        const SizedBox(height: 4),

        Text(
          value,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}