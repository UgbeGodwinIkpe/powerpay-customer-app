import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../widgets/profile_textfield.dart';
import '../widgets/save_button.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final name = TextEditingController(text: "John Doe");
  final phone = TextEditingController(text: "08031234567");
  final email = TextEditingController(text: "john@email.com");
  final address =
      TextEditingController(text: "12 Powerline Street, Garki, Abuja");

  @override
  void dispose() {
    name.dispose();
    phone.dispose();
    email.dispose();
    address.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F8FA),

      appBar: AppBar(
        backgroundColor: Color(0xff16A34A),
        elevation: 0,
        title: const Text("Edit Profile", style: TextStyle(color: Colors.white)),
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

            const CircleAvatar(
              radius: 45,
              child: Icon(Icons.person, size: 50),
            ),

            TextButton(
              onPressed: () {
                // TODO: Pick Image
              },
              child: const Text("Change Photo"),
            ),

            const SizedBox(height: 25),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [

                    ProfileTextField(
                      label: "Full Name",
                      controller: name,
                    ),

                    ProfileTextField(
                      label: "Phone Number",
                      controller: phone,
                    ),

                    ProfileTextField(
                      label: "Email Address",
                      controller: email,
                    ),

                    ProfileTextField(
                      label: "Address",
                      controller: address,
                    ),
                  ],
                ),
              ),
            ),

            SaveButton(
              text: "Save Changes",
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}