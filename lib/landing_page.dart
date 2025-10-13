import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:court_booking/home.dart';


class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold( 
    backgroundColor: Colors.grey[200],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,

          children: [
            Container(
              height: 380,
              width: 380,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/image.png'),
                  fit: BoxFit.cover
                ),
              ),
            ),

            // Container untuk text
            Container(
              height: 460,
              width: double.infinity,
              margin: EdgeInsets.symmetric(horizontal: 20),
              padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text("Court Booking",
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold,
                    fontSize: 40),),
                    SizedBox(height: 10,),
                    Text(
                      "Easily and quickly book sports courts at your convenience. Choose from a variety of courts, select your preferred duration, and confirm your booking seamlessly",
                      textAlign: TextAlign.center,
                      style:GoogleFonts.poppins(fontSize: 20, color: Colors.grey),

                    ),
                    SizedBox(height: 20),
                    //Button
                    GestureDetector(
                      onTap: () {
                        Navigator.push(context,
                        MaterialPageRoute(builder: (context) => home()),);
                      },
                      child: Container(
                        height: 50,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.black,
                        ),
                        child: Center(
                          child: Text(
                            "Get Started",
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                              fontSize: 20
                              
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                ),

          ],
        ),
      ),
    );
  }
}
