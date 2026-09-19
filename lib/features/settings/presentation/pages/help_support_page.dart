import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../widgets/faq_tile.dart';

class HelpSupportPage extends StatelessWidget {
  const HelpSupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F8FA),

      appBar: AppBar(
        backgroundColor: Color(0xff16A34A),
        elevation: 0,
        title: const Text("Help & Support",style: TextStyle(color: Colors.white)),
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_ios_new),
          color: Colors.white,
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          const Text(
            "Frequently Asked Questions",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          const FaqTile(
            question: "How do I pay my electricity bill?",
            answer:
                "Open Bills, select an outstanding bill and tap Pay Now.",
          ),

          const FaqTile(
            question: "How long does payment take?",
            answer:
                "Payments are processed instantly in most cases.",
          ),

          const FaqTile(
            question: "How do I report an outage?",
            answer:
                "Go to Complaints and submit a new complaint with photos if available.",
          ),

          const SizedBox(height: 30),

          const Text(
            "Contact Support",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Card(
            child: ListTile(
              leading: const Icon(Icons.call,
                  color: Color(0xff16A34A)),
              title: const Text("Call Us"),
              subtitle: const Text("+234 800 POWERPAY"),
              onTap: () {},
            ),
          ),

          Card(
            child: ListTile(
              leading: const Icon(Icons.email,
                  color: Color(0xff16A34A)),
              title: const Text("Email"),
              subtitle: const Text("support@powerpay.ng"),
              onTap: () {},
            ),
          ),

          Card(
            child: ListTile(
              leading: const Icon(Icons.chat_bubble_outline,
                  color: Color(0xff16A34A)),
              title: const Text("Live Chat"),
              subtitle:
                  const Text("Chat with our support team"),
              onTap: () {
                // TODO
              },
            ),
          ),
        ],
      ),
    );
  }
}