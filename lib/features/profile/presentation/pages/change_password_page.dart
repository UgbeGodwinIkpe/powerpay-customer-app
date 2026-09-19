import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../widgets/save_button.dart';

class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() =>
      _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {

  bool hideOld = true;
  bool hideNew = true;
  bool hideConfirm = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F8FA),

      appBar: AppBar(
        backgroundColor: Color(0xff16A34A),
        elevation: 0,
        title: const Text("Change Password", style: TextStyle(color: Colors.white)),
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_ios_new),
          color: Colors.white,
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            _passwordField(
              "Current Password",
              hideOld,
              () => setState(() => hideOld = !hideOld),
            ),

            const SizedBox(height: 18),

            _passwordField(
              "New Password",
              hideNew,
              () => setState(() => hideNew = !hideNew),
            ),

            const SizedBox(height: 18),

            _passwordField(
              "Confirm Password",
              hideConfirm,
              () => setState(() => hideConfirm = !hideConfirm),
            ),

            const Spacer(),

            SaveButton(
              text: "Update Password",
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _passwordField(
      String hint,
      bool obscure,
      VoidCallback toggle,
      ) {
    return TextField(
      obscureText: obscure,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        suffixIcon: IconButton(
          onPressed: toggle,
          icon: Icon(
            obscure
                ? Icons.visibility_off
                : Icons.visibility,
          ),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}