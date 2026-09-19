// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';

// import '../widgets/profile_header.dart';
// import '../widgets/profile_info_tile.dart';
// import '../widgets/profile_section_title.dart';

// class ProfilePage extends StatelessWidget {
//   const ProfilePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xffF7F8FA),

//       body: Stack(
//         children: [
//           const ProfileHeader(),

//           Positioned(
//             top: 170,
//             left: 0,
//             right: 0,
//             bottom: 0,
//             child: Container(
//               decoration: const BoxDecoration(
//                 color: Color(0xffF7F8FA),
//                 borderRadius: BorderRadius.only(
//                   topLeft: Radius.circular(28),
//                   topRight: Radius.circular(28),
//                 ),
//               ),
//               child: SafeArea(
//                 top: false,
//                 child: ListView(
//                   padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
//                   children: [

//                     const ProfileSectionTitle(
//                       title: "Account Information",
//                     ),

//                     ProfileInfoTile(
//                       title: "Account Number",
//                       value: "1234 5678 9012",
//                     ),

//                     const Divider(),

//                     ProfileInfoTile(
//                       title: "Customer Name",
//                       value: "John Doe",
//                     ),

//                     const Divider(),

//                     ProfileInfoTile(
//                       title: "Address",
//                       value: "12, Powerline Street,\nGarki, Abuja",
//                     ),

//                     const SizedBox(height: 20),

//                     const ProfileSectionTitle(
//                       title: "More Options",
//                     ),

//                     ProfileInfoTile(
//                       title: "Edit Profile",
//                       value: "",
//                       onTap: () {},
//                     ),

//                     const Divider(),

//                     ProfileInfoTile(
//                       title: "Change Password",
//                       value: "",
//                       onTap: () {},
//                     ),

//                     const SizedBox(height: 40),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:powerpay/features/dashboard/presentation/widgets/dashboard_bottom_nav.dart';

import '../widgets/profile_header.dart';
import '../widgets/profile_info_tile.dart';
import '../widgets/profile_section_title.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: DashboardBottomNav(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });

          // TODO:
          // Navigate to Bills
          // Payments
          // Support
          // More
          switch (index) {
            case 0:
              context.go('/dashboard');
              break;
            case 1:
              context.go('/bills');
              break;
            case 2:
              context.go('/payment-history');
              break;
            case 3:
            // context.go('/support');
              break;
            case 4:
              context.go('/profile');
              break;
          }
        },
      ),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            backgroundColor: const Color(0xff16A34A),
            flexibleSpace: const FlexibleSpaceBar(
              background: ProfileHeader(),
            ),
          ),
          SliverToBoxAdapter(
            child: Transform.translate(
              offset: const Offset(0, -25),
              child: Container(
                decoration: const BoxDecoration(
                  color: Color(0xffF7F8FA),
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(28),
                  ),
                ),
                child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const ProfileSectionTitle(
                      title: "Account Information",
                    ),

                    ProfileInfoTile(
                      title: "Account Number",
                      value: "1234 5678 9012",
                    ),

                    const Divider(),

                    ProfileInfoTile(
                      title: "Customer Name",
                      value: "John Doe",
                    ),

                    const Divider(),

                    ProfileInfoTile(
                      title: "Address",
                      value: "12, Powerline Street,\nGarki, Abuja",
                    ),

                    const SizedBox(height: 20),

                    const ProfileSectionTitle(
                      title: "More Options",
                    ),

                    ProfileInfoTile(
                      title: "Edit Profile",
                      value: "",
                      onTap: () {context.push('/edit-profile');},
                    ),

                    const Divider(),

                    // ProfileInfoTile(
                    //   title: "Change Password",
                    //   value: "",
                    //   onTap: () {context.push('/change-password');},
                    // ),

                    // const SizedBox(height: 40),
                        ],
                      ),
                    ),
                  )
                ),// Profile content
              ),
            ),
          
        ],
      ),
    );
  }
}

