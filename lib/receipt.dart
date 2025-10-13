import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:court_booking/home.dart';

class Receipt extends StatefulWidget {
  const Receipt({super.key, required this.court, required this.price, required this.env, required this.benefit, required this.duration, required this.method});

  final String court;
  final int price;
  final String env;
  final String benefit;
  final String duration;
  final String method;

  @override
  State<Receipt> createState() => _ReceiptState();
}

class _ReceiptState extends State<Receipt> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              SizedBox(height: 100,),
              CircleAvatar(
                backgroundColor: Colors.grey[200],
                radius: 60,
                child: Icon(
                  Icons.check_rounded,
                  size: 80,
                  color: Colors.black,
                ),
              ),

              SizedBox(height: 20,),

              Text("Booking Successful", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 25),),

              SizedBox(height: 10,),

              Text("Your court has been reserved successfully", style: GoogleFonts.poppins(color: Colors.grey, fontSize: 15),),

              SizedBox(height: 50,),

              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Booking Details", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 25),),
                      SizedBox(height: 15,),
                      Row(
                        children: [
                          Text("Court Name", style: GoogleFonts.poppins(fontSize: 15),),
                          Spacer(),
                          Text("${widget.court}", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 15),),
                        ],
                      ),

                      SizedBox(height: 10,),

                      Row(
                        children: [
                          Text("Date", style: GoogleFonts.poppins(fontSize: 15),),
                          Spacer(),
                          Text(DateFormat('MMM d').format(DateTime.now()), style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 15),),
                        ],
                      ),

                      SizedBox(height: 10,),

                      Row(
                        children: [
                          Text("Duration", style: GoogleFonts.poppins(fontSize: 15),),
                          Spacer(),
                          Text("${widget.duration}", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 15),),
                        ],
                      ),

                      SizedBox(height: 10,),

                      Row(
                        children: [
                          Text("Payment Menthod", style: GoogleFonts.poppins(fontSize: 15),),
                          Spacer(),
                          Text("${widget.method}", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 15),),
                        ],
                      ),

                      SizedBox(height: 10,),

                      Divider(color: Colors.black, thickness: 2,),

                      SizedBox(height: 10,),

                      Row(
                        children: [
                          Text("Total Price", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 15),),
                          Spacer(),
                          Text("Rp. ${NumberFormat('#,###', 'id_ID').format(widget.price)}", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 20),),
                        ],
                      ),

                    ],
                  ),
                ),
              ),

              SizedBox(height: 30,),

              Container(
                          height: 50,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.black,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Icon(Icons.download, color: Colors.white,),
                              SizedBox(width: 5,),
                              Text(
                              "Download Receipt",
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                                fontSize: 20
                              ),
                            ),
                            ]
                          ),
                        ),

                SizedBox(height: 20,),

              GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => home())),
                child: Container(
                            height: 50,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.grey[200],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Icon(Icons.home, color: Colors.black,),
                                SizedBox(width: 5,),
                                Text(
                                "Bakc to Home",
                                style: GoogleFonts.poppins(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 20
                                ),
                              ),
                              ]
                            ),
                          ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}