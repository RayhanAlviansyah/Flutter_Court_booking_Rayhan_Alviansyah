import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:court_booking/receipt.dart';
import 'package:intl/intl.dart';


class QrPayment extends StatefulWidget {
  const QrPayment({super.key, required this.court, required this.price, required this.env, required this.benefit, required this.duration, required this.method});

  final String court;
  final int price;
  final String env;
  final String benefit;
  final String duration;
  final String method;

  @override
  State<QrPayment> createState() => _QrPaymentState();
}

class _QrPaymentState extends State<QrPayment> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Qr Payment",  style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 20),),
        backgroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          children: [

            SizedBox(height: 40,),

            Text("Payment Amount", 
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold, 
                fontSize: 30),
              ),

            SizedBox(height: 10,),

            Text("Rp. ${NumberFormat('#,###', 'id_ID').format(widget.price)}", 
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold, 
                fontSize: 35),
                ),

            SizedBox(height: 40,),

            Container(
              height: 230,
              width: 230,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                image: DecorationImage(
                  image: Image.asset('assets/images/qr_code.png',
                  height: 200,
                  width: 200,
                  fit: BoxFit.cover,
                  ).image,
                ),
              ),
            ),

            SizedBox(height: 40,),
            Text(
              "Scan To Pay", 
              style: GoogleFonts.poppins(
                color: Colors.black,
                fontWeight: FontWeight.w600,
                fontSize: 20),
                ),

            SizedBox(height: 10,),
            Text(
              "Point your camera at the QR code",  
              style: GoogleFonts.poppins(
                color: Colors.grey[500],
                fontSize: 15),
                ),

            SizedBox(height: 10,),
            Text(
              "Open your mobile banking or e-wallet app \n"
              "and scan the QR code above to complete \n"
              "your payment.", 
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                color: Colors.grey[700],
                fontSize: 15),
                ),

            SizedBox(height: 40,),

            GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => Receipt(
                court: widget.court,
                price: widget.price,
                env: widget.env,
                benefit: widget.benefit,
                duration: widget.duration,
                method: widget.method
              ))),
              child: Container(
                          height: 50,
                          width: 380,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.black,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Icon(Icons.check, color: Colors.white,),
                              SizedBox(width: 5,),
                              Text(
                              "I Have Paid",
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                                fontSize: 20
                              ),
                            ),
                            ]
                          ),
                        ),
            ),

                      SizedBox(height: 20,),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.share, color: Colors.grey[500],size: 15,),
                  SizedBox(width: 5,),
                  Text(
                    "Share",
                    style: GoogleFonts.poppins(
                      color: Colors.grey[500],
                      fontWeight: FontWeight.w500,
                      fontSize: 15
                    ),
                  ),
                  SizedBox(width: 20,),
                  Icon(Icons.save_alt, color: Colors.grey[500], size:15,),
                  SizedBox(width: 5,),
                  Text(
                    "Save",
                    style: GoogleFonts.poppins(
                      color: Colors.grey[500],
                      fontWeight: FontWeight.w500,
                      fontSize: 15
                    ),
                  ),
                ],
              )
          ],
        ),
      ),

    );
  }
}