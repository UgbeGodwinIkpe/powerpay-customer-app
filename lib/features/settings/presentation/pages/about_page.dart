import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../widgets/about_tile.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F8FA),

      appBar: AppBar(
       backgroundColor: Color(0xff16A34A),
        elevation: 0,
        title: const Text("About PowerPay",style: TextStyle(color: Colors.white)),
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_ios_new),
          color: Colors.white,
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          const SizedBox(height: 20),

          const CircleAvatar(
            radius: 45,
            backgroundColor: Color(0xff16A34A),
            child: Icon(
              Icons.flash_on,
              color: Colors.white,
              size: 45,
            ),
          ),

          const SizedBox(height: 20),

          const Center(
            child: Text(
              "PowerPay",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const Center(
            child: Text("Version 1.0.0"),
          ),

          const SizedBox(height: 35),

          AboutTile(
            title: "Privacy Policy",
            onTap: () {},
          ),

          AboutTile(
            title: "Terms & Conditions",
            onTap: () {},
          ),

          AboutTile(
            title: "Licenses",
            onTap: () {
              showLicensePage(
                context: context,
                applicationName: "PowerPay",
                applicationVersion: "Version 1.0.0",
                applicationLegalese: "© 2026 PowerPay. All rights reserved.",
                applicationIcon: const CircleAvatar(
                  radius: 30,
                  backgroundColor: Color(0xff16A34A),
                  child: Icon(
                    Icons.flash_on,
                    color: Colors.white,
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 35),

          const Center(
            child: Text(
              "© 2026 PowerPay\nAll Rights Reserved",
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}