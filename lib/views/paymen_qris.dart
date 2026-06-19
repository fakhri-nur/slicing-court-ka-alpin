import 'package:booking_court/views/payment_success.dart';
import 'package:booking_court/widget/button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PaymenQris extends StatelessWidget {
  const PaymenQris({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Payment with QRIS",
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
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Payment Amount",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
              ),
              Text("Rp. 55.000",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 20,
              ),
              ),
              SizedBox(height: 20,),
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.grey
                ),
                child: Icon(Icons.qr_code_2, size: 200,),
              ),
              SizedBox(height: 20,),
              Text("Scan to Pay",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
              ),
              Text("Point your camera at the QR code to scan and complete your payment",
              style: GoogleFonts.poppins(
                color: Colors.grey.shade500,
              ),
              ),
              SizedBox(height: 10,),
              Text("Open your mobile banking app or e-wallet app, select the QR code scanning feature, and point your camera at the QR code to complete the payment.",
              style: GoogleFonts.poppins(
                color: Colors.grey.shade600,
              ),
              textAlign: TextAlign.center,
              ),
              SizedBox(height: 20,),
              CustomButton(textButton: "I have paid", onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => PaymentSuccess()));
              },)
            ],
          ),
        ),
      ),
    );
  }
}