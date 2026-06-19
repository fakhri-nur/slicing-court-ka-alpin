import 'package:booking_court/views/home_page.dart';
import 'package:booking_court/widget/button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 250,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.grey,
                ),
              ),
              SizedBox(height: 20),
              Text(
                "Court Booking",
                style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 24),
              ),
              SizedBox(height: 20),
              Text(
                textAlign: TextAlign.center,
                "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Donec auctor, nisl eget ultricies lacinia, nunc nisl aliquam nisl, eget aliquam nunc nisl eget nunc.",
                style: GoogleFonts.poppins(fontSize: 18),
              ),
              SizedBox(height: 10),
              Text(
                textAlign: TextAlign.center,
                "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Donec auctor, nisl eget ultricies lacinia, nunc nisl aliquam nisl, eget aliquam nunc nisl eget nunc.",
                style: GoogleFonts.poppins(fontSize: 18),
              ),
              SizedBox(height: 10),
              CustomButton(textButton: "Start", onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage()));
              },)
            ],
          ),
        ),
      ),
    );
  }
}
