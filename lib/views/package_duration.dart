import 'package:booking_court/views/order_summary.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';  

class PackageDuration extends StatelessWidget {
  const PackageDuration({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Package Duration",
        style: GoogleFonts.poppins(
          fontWeight: FontWeight.w600,
          fontSize: 18),
          ),
          centerTitle: true,
          // automaticallyImplyLeading: false,
          backgroundColor: Colors.white,
          elevation: 2,
          surfaceTintColor: Colors.white,
      ),
      body: Padding(padding: EdgeInsetsGeometry.symmetric(
        horizontal: 30,
        vertical: 20,
      ),
      child: ListView.separated(
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => OrderSummary()));
            },
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade600,
                width: 1.5),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text("1 Hour", style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                      ),
                      Spacer(),
                      Text("Rp. 50.000", style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                      ),
                    ],
                  ),
                  SizedBox(height: 5),
                  Row(
                    children: [
                      Text("Perfect for training", style: GoogleFonts.poppins(
                        fontSize: 12,
                      ),
                      ),
                      Spacer(),
                      Text("per session", style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          );
        },
        separatorBuilder: (context, index) => SizedBox(height: 12),
        itemCount: 5,
      ),
      ),
    );
  }
}