import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:court_booking/payment_method.dart';

class OrderSummary extends StatefulWidget {
  const OrderSummary({super.key, required this.court, required this.price, required this.env, required this.benefit, required this.duration});

  final String court;
  final int price;
  final String env;
  final String benefit;
  final int duration;

  totalharga(){
    return price + 5000;
  }

  @override
  State<OrderSummary> createState() => _OrderSummaryState();
}

class _OrderSummaryState extends State<OrderSummary> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Order summary",
        style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 20),),
        backgroundColor: Colors.white,
        centerTitle: true,
      ),

      body: Center(
        child: Padding(
          padding:EdgeInsets.symmetric(vertical: 20, horizontal: 18),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding:EdgeInsets.symmetric(vertical: 20, horizontal: 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.court, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 25),),
                      SizedBox(height: 15,),
                      Row(
                        children: [
                          Icon(
                            Icons.location_on, 
                            color: Colors.black,
                          ),
                          Text("Location", style: GoogleFonts.poppins( fontSize: 15),),
                        ],
                      ),

                      SizedBox(height: 30,),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.calendar_today, color: Colors.black),
                              SizedBox(width: 6),
                              Text("Date" , style: GoogleFonts.poppins(fontWeight: FontWeight.bold),),
                            ],
                          ),
                          Text(
                            "Today, " + DateFormat('MMM d').format(DateTime.now()),
                            style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      Divider(
                        thickness: 1,
                        color: Colors.black,
                      ),
                      SizedBox(height: 30,),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.timelapse_rounded, color: Colors.black),
                              SizedBox(width: 6),
                              Text("duration" , style: GoogleFonts.poppins(fontWeight: FontWeight.bold),),
                            ],
                          ),
                          Text(
                            widget.duration.toString() + " hours",
                            style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      Divider(
                        thickness: 1,
                        color: Colors.black,
                      ),

                      SizedBox(height: 30,),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.attach_money_sharp, color: Colors.black),
                              SizedBox(width: 6),
                              Text("Price Per Hours" , style: GoogleFonts.poppins(fontWeight: FontWeight.bold),),
                            ],
                          ),
                          Text(
                            "Rp. ${NumberFormat('#,###', 'id_ID').format(widget.price.toDouble())}",
                            style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),

                      SizedBox(height: 50,),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Text("Sub Total (${widget.duration} Hours)" , style: GoogleFonts.poppins(fontWeight: FontWeight.w600 ,color: Colors.grey[600]),),
                            ],
                          ),
                          Text(
                            "${NumberFormat('#,###', 'id_ID').format(widget.price.toDouble())}",
                            style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),

                      SizedBox(height: 20,),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Text("Service Fee" , style: GoogleFonts.poppins(fontWeight: FontWeight.w600 ,color: Colors.grey[600]),),
                            ],
                          ),
                          Text(
                            "Rp. 5.000",
                            style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),

                      SizedBox(height: 40,),

                                            Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Text("Total" , style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 20 ),),
                            ],
                          ),
                          Text(
                            "Rp. ${NumberFormat('#,###', 'id_ID').format(widget.totalharga().toDouble())}",
                            style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 20),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                ),

                SizedBox(height: 60),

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
                                    Text("Free cancellation up to 5 hours before\n"
                                        "your booking time. Equipment rental\n"
                                        "available on site.", style: GoogleFonts.poppins(),),
                                  ],
                                ),
                              ),
                            ],
                          )
                        ),
                      ),

                      SizedBox(height: 30,),

                      GestureDetector(
                        onTap: () {Navigator.push(context, MaterialPageRoute(builder: (context) => PaymentMethod(
                      court: widget.court,
                      price: widget.totalharga(),
                      env: widget.env,
                      benefit: widget.benefit,
                      duration: widget.duration.toString(),
                        )));},
                        child: Container(
                          height: 50,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.black,
                          ),
                          child: Center(
                            child: Text(
                              "Choose Payment Method",
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                                fontSize: 20
                              ),
                            ),
                          ),
                          
                        ),
                      )
            ],
          ),
        ),
      ),
    );
  }
}