import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../widgets/logout_button.dart';
import '../widgets/settings_section_title.dart';
import '../widgets/settings_tile.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() =>
      _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {

  bool biometric = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F8FA),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Color(0xff16A34A),
        title: const Text("Settings", style: TextStyle(color: Colors.white)),
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_ios_new),
          color: Colors.white,
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          const SettingsSectionTitle(
            title: "Security",
          ),

          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius:
                  BorderRadius.circular(14),
            ),
            child: Column(
              children: [

                SettingsTile(
                  title: "Change Password",
                  onTap: () {
                    context.push('/change-password');
                  },
                ),

                Divider(height: 1),

                SettingsTile(
                  title: "Biometric Login",
                  trailing: Switch(
                    value: biometric,
                    activeColor:
                        const Color(0xff16A34A),
                    onChanged: (value) {
                      setState(() {
                        biometric = value;
                      });
                    },
                  ),
                ),

                Divider(height: 1),

                SettingsTile(
                  title: "Notification Preferences",
                  onTap: () {},
                ),

                Divider(height: 1),

                SettingsTile(
                  title: "Language",
                  subtitle: "English",
                  onTap: () {},
                ),
              ],
            ),
          ),

          const SettingsSectionTitle(
            title: "Support",
          ),

          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius:
                  BorderRadius.circular(14),
            ),
            child: Column(
              children: [

                SettingsTile(
                  title: "Help & Support",
                  onTap: () {context.push('/help-support');},
                ),

                Divider(height: 1),

                SettingsTile(
                  title: "About PowerPay",
                  onTap: () {context.push('/about');},
                ),
              ],
            ),
          ),

          const SizedBox(height: 40),

          LogoutButton(
            onPressed: () {
              context.go('/login');
            },
          ),
        ],
      ),
    );
  }
}