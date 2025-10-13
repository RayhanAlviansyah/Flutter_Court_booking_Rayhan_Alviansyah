import 'package:court_booking/order_summary.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class PackageDuration extends StatefulWidget {
  const PackageDuration({
    super.key,
    required this.court,
    required this.price,
    required this.env,
    required this.benefit,
  });

  final String court;
  final int price;
  final String env;
  final String benefit;

  final int duration1 = 1;
  final int duration2 = 2;
  final int duration3 = 3;

  int totalPrice1() {
    return price * duration1;
  }

  int totalPrice2() {
    return price * duration2;
  }

  int totalPrice3() {
    return price * duration3;
  }

  int durationset1() {
    return duration1;
  }

  int durationset2() {
    return duration2;
  }

  int durationset3() {
    return duration3;
  }

  @override
  State<PackageDuration> createState() => _PackageDurationState();
}

class _PackageDurationState extends State<PackageDuration> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text("Package Duration", 
        style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 20),),
        backgroundColor: Colors.white,
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 20),
        child: Column(
          children: [
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => OrderSummary(
                      court: widget.court,
                      price: widget.totalPrice1(),
                      env: widget.env,
                      benefit: widget.benefit,
                      duration: widget.durationset1(),
                    )),
                  );
                },
                child: Card(
                  elevation: 2,
                  color:Colors.white, // warna kuning lembut seperti di gambar
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding:EdgeInsets.symmetric(vertical: 20, horizontal: 18),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Nama & Subtext
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "1 Hour",
                                style:GoogleFonts.poppins(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 22,
                                ),
                              ),
                              Text(
                                "Perfect for Training",
                                style: GoogleFonts.poppins(
                                  fontSize: 18,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                        
                        // Rating / Icon di kanan
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children:[
                            
                              Text(
                                "Rp. ${NumberFormat('#,###', 'id_ID').format(widget.totalPrice1())}",
                                style:GoogleFonts.poppins(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 25,
                                ),
                              ),
                              Text(
                                "Per Session",
                                style: GoogleFonts.poppins(
                                  fontSize: 15,
                                  color: Colors.grey[600],
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
        
              SizedBox(height: 20,),
        
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => OrderSummary(
                      court: widget.court,
                      price: widget.totalPrice2(),
                      env: widget.env,
                      benefit: widget.benefit,
                      duration: widget.durationset2(),
                    )),
                  );
                },
                    child: Card(
                      elevation: 2,
                      color:Colors.white, 
                      shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                          padding:EdgeInsets.symmetric(vertical: 20, horizontal: 18),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                           // Nama & Subtext
                            Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "2 Hour",
                                style:GoogleFonts.poppins(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 22,
                                ),
                              ),
                              Text(
                                "Best Value for Group",
                                style: GoogleFonts.poppins(
                                  fontSize: 18,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                                                    ),
                                                  ),
                                    
                                                  // Rating / Icon di kanan
                                                  Column(
                                                    crossAxisAlignment: CrossAxisAlignment.end,
                                                    children:[
                            
                              Text(
                                "Rp. ${NumberFormat('#,###', 'id_ID').format(widget.totalPrice2())}",
                                style:GoogleFonts.poppins(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 25,
                                ),
                              ),
                              Text(
                                "Per Session",
                                style: GoogleFonts.poppins(
                                  fontSize: 15,
                                  color: Colors.grey[600],
                                ),
                              ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                          ),
        
              SizedBox(height: 20,),
        
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => OrderSummary(
                      court: widget.court,
                      price: widget.totalPrice3(),
                      env: widget.env,
                      benefit: widget.benefit,
                      duration: widget.durationset3(),
                    )),
                  );
                },
                child: Card(
                  elevation: 2,
                  color:Colors.white, 
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding:EdgeInsets.symmetric(vertical: 20, horizontal: 18),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Nama & Subtext
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "3 Hour",
                                style:GoogleFonts.poppins(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 22,
                                ),
                              ),
                              Text(
                                "Great for Tournament",
                                style: GoogleFonts.poppins(
                                  fontSize: 18,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                        
                        // Rating / Icon di kanan
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children:[
                            
                              Text(
                                "Rp. ${NumberFormat('#,###', 'id_ID').format(widget.totalPrice3())}",
                                style:GoogleFonts.poppins(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 25,
                                ),
                              ),
                              Text(
                                "Per Session",
                                style: GoogleFonts.poppins(
                                  fontSize: 15,
                                  color: Colors.grey[600],
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
        
          ],
        ),
      ),
    );
  }
}