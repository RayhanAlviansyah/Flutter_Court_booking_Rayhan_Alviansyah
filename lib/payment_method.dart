import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:court_booking/qr_payment.dart';
import 'package:court_booking/receipt.dart';

class PaymentMethod extends StatefulWidget {
  const PaymentMethod({super.key, required this.court, required this.price, required this.env, required this.benefit, required this.duration});
  final String court;
  final int price;
  final String env;
  final String benefit;
  final String duration;

  CashMethod() {
    return "Cash Payment";
  }

  QrMethod() {
    return "Qr Payment";
  }

  @override
  State<PaymentMethod> createState() => _PaymentMethodState();
}

class _PaymentMethodState extends State<PaymentMethod> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white70,
      appBar: AppBar(
        title: Text("Payment Method", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 20),),
        backgroundColor: Colors.white,
        centerTitle: true,
      ),

      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 50,),
            Text("Payment Method", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 25),),
            SizedBox(height: 10,),
            Text("Select your preferred payment method", style: GoogleFonts.poppins(color: Colors.grey, fontSize: 15),),

            SizedBox(height: 30,),

            GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => Receipt(
                  court: widget.court,
                  price: widget.price,
                  env: widget.env,
                  benefit: widget.benefit,
                  duration: widget.duration,
                  method: widget.CashMethod(),
                )));
              },
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Color.fromARGB(76, 158, 158, 158), width: 2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: EdgeInsetsGeometry.symmetric(horizontal: 40, vertical: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.grey[300],
                            radius: 30,
                            child: 
                            Icon(Icons.payments, size: 30, color: Colors.black,)),
                          SizedBox(width: 20,),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Pay On Location", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 20),),
                              Text("Cash Payment", style: GoogleFonts.poppins(fontSize: 18),),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 10,),
                      Divider(color: Colors.grey[300],thickness: 0.5,),
              
                      Text("Pay with cash when you arrive at the location", style: GoogleFonts.poppins(color: Colors.grey, fontSize: 15),),
                    ],
                  ),
                ),
              ),
            ),

            SizedBox(height: 30,),

            GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => QrPayment(
                  court: widget.court,
                  price: widget.price,
                  env: widget.env,
                  benefit: widget.benefit,
                  duration: widget.duration,
                  method: widget.QrMethod(),
                )));
              },
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Color.fromARGB(76, 158, 158, 158), width: 2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: EdgeInsetsGeometry.symmetric(horizontal: 40, vertical: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.grey[300],
                            radius: 30,
                            child: 
                            Icon(Icons.qr_code, size: 30, color: Colors.black,)),
                          SizedBox(width: 20,),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Pay Via QRIS", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 20),),
                              Text("Digital Payment", style: GoogleFonts.poppins(fontSize: 18),),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 10,),
                      Divider(color: Colors.grey[300],thickness: 0.5,),
              
                      Text("Scan QR code to pay instantly with your e-wallet", style: GoogleFonts.poppins(color: Colors.grey, fontSize: 15),),
                    ],
                  ),
                ),
              ),
            ),

            SizedBox(height: 30,),

                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Padding(
                          padding:EdgeInsets.symmetric(vertical: 20, horizontal: 30),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.info, color: Colors.black),
                              SizedBox(width: 15,),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Booking policy", style: GoogleFonts.poppins(fontWeight: FontWeight.bold),),
                                    Text("Your payment method can’t be\n"
                                        "changed after completing the order\n",
                                        style: GoogleFonts.poppins(),),
                                  ],
                                ),
                              ),
                            ],
                          )
                        ),
                      ),
          ]
        ),
      ),
    );
  }
}