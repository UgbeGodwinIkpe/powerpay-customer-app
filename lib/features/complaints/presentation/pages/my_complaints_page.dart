import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/complaint.dart';
import '../widgets/complaint_card.dart';

class MyComplaintsPage extends StatelessWidget {
  const MyComplaintsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final complaints = [

      Complaint(
        id: "COMP-2024-000123",
        title: "No Power",
        date: "28 May 2024",
        status: "In Progress",
      ),

      Complaint(
        id: "COMP-2024-000122",
        title: "Transformer Fault",
        date: "10 May 2024",
        status: "Resolved",
      ),

      Complaint(
        id: "COMP-2024-000121",
        title: "Voltage Problem",
        date: "02 May 2024",
        status: "Closed",
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xffF7F8FA),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "My Complaints",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.black,
          ),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/dashboard');
            }
          },
        ),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: complaints.length,
        itemBuilder: (_, index) {
          return ComplaintCard(
            complaint: complaints[index],
            onTap: () {
              // TODO:
              // Open complaint details
              context.push('/complaint-view');
            },
          );
        },
      ),
    );
  }
}