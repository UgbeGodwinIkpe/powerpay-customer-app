import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/complaint_type.dart';
import '../widgets/complaint_tile.dart';

class ComplaintTypePage extends StatefulWidget {
  const ComplaintTypePage({super.key});

  @override
  State<ComplaintTypePage> createState() =>
      _ComplaintTypePageState();
}

class _ComplaintTypePageState
    extends State<ComplaintTypePage> {

  int selectedIndex = 0;

  final List<ComplaintType> complaints = [

    ComplaintType(
      title: "No Power",
      icon: Icons.flash_on,
      color: Colors.orange,
    ),

    ComplaintType(
      title: "Wrong Estimated Bill",
      icon: Icons.receipt_long,
      color: Colors.green,
    ),

    ComplaintType(
      title: "Voltage Problem",
      icon: Icons.electric_bolt,
      color: Colors.red,
    ),

    ComplaintType(
      title: "Transformer Fault",
      icon: Icons.factory,
      color: Colors.purple,
    ),

    ComplaintType(
      title: "Wire / Pole Issue",
      icon: Icons.power,
      color: Colors.blueGrey,
    ),

    ComplaintType(
      title: "Other Issues",
      icon: Icons.help_outline,
      color: Colors.pink,
    ),
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xffF7F8FA),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Report Complaint",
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
          onPressed: () => context.pop(),
        ),
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20),
        child: SizedBox(
          height: 52,
          child: ElevatedButton(
            onPressed: () {
              context.push('/complaint-details');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xff16A34A),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text("Next", style: TextStyle(color: Colors.white),),
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const SizedBox(height: 10),

            const Text(
              "Select Complaint Type",
              style: TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 18),

            Expanded(
              child: ListView.builder(
                itemCount: complaints.length,
                itemBuilder: (_, index) {

                  return ComplaintTile(
                    complaint: complaints[index],
                    selected: selectedIndex == index,
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}