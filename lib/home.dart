import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:court_booking/favorite.dart';
import 'package:court_booking/package_duration.dart';
import 'package:court_booking/favorite_manager.dart';

class home extends StatefulWidget {
  const home({super.key});

  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home> {
  var court_A = "Futsal Court A";
  var court_B = "Basketball Court B";
  var court_C = "Badminton Court C";
  var court_D = "Tennis Court D";
  var court_E = "Vollyball Court E";

  var env_1 = "Indoor";
  var env_2 = "Outdoor";

  var Benefit_1 = "Air Conditioned";
  var Benefit_2 = "Premium Floor";
  var Benefit_3 = "Wooden Floor";
  var Benefit_4 = "hard Surface";
  var Benefit_5 = "synthetic Surface";

  int price_1 = 50000;
  int price_2 = 75000;
  int price_3 = 45000;
  int price_4 = 80000;
  int price_5 = 60000;

  var court = "";
  int price = 0;
  var env = "";
  var benefit = "";

  _setCourtA() {
    setState(() {
      court = court_A;
      price = price_1;
      env = env_1;
      benefit = Benefit_1;
    });
  }

  _setCourtB() {
    setState(() {
      court = court_B;
      price = price_2;
      env = env_2;
      benefit = Benefit_2;
    });
  }

  _setCourtC() {
    setState(() {
      court = court_C;
      price = price_3;
      env = env_1;
      benefit = Benefit_3;
    });
  }

  _setCourtD() {
    setState(() {
      court = court_D;
      price = price_4;
      env = env_2;
      benefit = Benefit_4;
    });
  }

  _setCourtE() {
    setState(() {
      court = court_E;
      price = price_5;
      env = env_1;
      benefit = Benefit_5;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text(
          "Sport Courts",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        backgroundColor: Colors.white,
        centerTitle: true,
        actions: [
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: IconButton(
                icon: Icon(Icons.favorite, color: Colors.red),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Favorite()),
                );},
              ),
            ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Card 1
              Card(
                elevation: 4,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                      child: Image.asset(
                        'assets/images/court_1.png',
                        height: 240,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
          
                    Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Nama + rating
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                court_A,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              Row(
                                children: [
                                  Icon(Icons.star, color: Colors.amber, size: 18),
                                  SizedBox(width: 4),
                                  Text("4.8"),
                                ],
                              ),
                            ],
                          ),
          
                          SizedBox(height: 6),
          
                          // Detail fasilitas
                          Text(
                            "$env_1 • $Benefit_1",
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 13,
                            ),
                          ),
          
                          SizedBox(height: 10),
          
                          Row(
                            children: [
                              // Harga
                              Text(
                                "Rp ${NumberFormat('#,###', 'id_ID').format(price_1)}/hour",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
          
                              Spacer(),
          
                              Padding(
                                padding: const EdgeInsets.only(right: 5),
                                child: IconButton(
                                  icon: Icon(
                                    FavoriteManager.isFavorite({
                                      'name': court_A,
                                      'env': env_1,
                                      'benefit': Benefit_1,
                                      'price': price_1,
                                      'image': 'assets/images/court_1.png',
                                    })
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: FavoriteManager.isFavorite({
                                      'name': court_A,
                                      'env': env_1,
                                      'benefit': Benefit_1,
                                      'price': price_1,
                                      'image': 'assets/images/court_1.png',
                                    })
                                        ? Colors.pink
                                        : Colors.black,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      FavoriteManager.toggleFavorite({
                                        'name': court_A,
                                        'env': env_1,
                                        'benefit': Benefit_1,
                                        'price': price_1,
                                        'image': 'assets/images/court_1.png',
                                      });
                                    });
                                  },
                                ),
                              ),
          
                              // Tombol Select
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  backgroundColor: Colors.black,
                                ),
                                onPressed: () {
                                  _setCourtA();
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => PackageDuration(court: court, price: price, env: env, benefit: benefit),
                                    ),
                                  );
                                },
                                child: Text(
                                  "Select",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          
              SizedBox(height: 20),
          
              // Card 2
              Card(
                elevation: 4,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                      child: Image.asset(
                        'assets/images/court_2.png',
                        height: 240,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
          
                    Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Nama + rating
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                court_B,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              Row(
                                children: [
                                  Icon(Icons.star, color: Colors.amber, size: 18),
                                  SizedBox(width: 4),
                                  Text("4.7"),
                                ],
                              ),
                            ],
                          ),
          
                          SizedBox(height: 6),
          
                          // Detail fasilitas
                          Text(
                            "$env_2 • $Benefit_2",
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 13,
                            ),
                          ),
          
                          SizedBox(height: 10),
          
                          Row(
                            children: [
                              // Harga
                              Text(
                                "Rp ${NumberFormat('#,###', 'id_ID').format(price_2)}/hour",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
          
                              Spacer(),
          
                              Padding(
                                padding: const EdgeInsets.only(right: 5),
                                child: IconButton(
                                    icon: Icon(
                                      FavoriteManager.isFavorite({
                                        'name': court_B,
                                        'env': env_2,
                                        'benefit': Benefit_2,
                                        'price': price_2,
                                        'image': 'assets/images/court_2.png',
                                      })
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                      color: FavoriteManager.isFavorite({
                                        'name': court_B,
                                        'env': env_2,
                                        'benefit': Benefit_2,
                                        'price': price_2,
                                        'image': 'assets/images/court_2.png',
                                      })
                                          ? Colors.pink
                                          : Colors.black,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        FavoriteManager.toggleFavorite({
                                          'name': court_B,
                                          'env': env_2,
                                          'benefit': Benefit_2,
                                          'price': price_2,
                                          'image': 'assets/images/court_2.png',
                                        });
                                      });
                                    },
                                  ),
                              ),
          
                              // Tombol Select
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  backgroundColor: Colors.black,
                                ),
                                onPressed: () {
                                _setCourtB();
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => PackageDuration(court: court, price: price, env: env, benefit: benefit),
                                    ),
                                  );
                                },
                                child: Text(
                                  "Select",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          
              SizedBox(height: 20),
          
              // Card 3
              Card(
                elevation: 4,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                      child: Image.asset(
                        'assets/images/court_3.png',
                        height: 240,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
          
                    Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Nama + rating
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                court_C,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              Row(
                                children: [
                                  Icon(Icons.star, color: Colors.amber, size: 18),
                                  SizedBox(width: 4),
                                  Text("4.9"),
                                ],
                              ),
                            ],
                          ),
          
                          SizedBox(height: 6),
          
                          // Detail fasilitas
                          Text(
                            "$env_1 • $Benefit_3",
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 13,
                            ),
                          ),
          
                          SizedBox(height: 10),
          
                          Row(
                            children: [
                              // Harga
                              Text(
                                "Rp ${NumberFormat('#,###', 'id_ID').format(price_3)}/hour",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
          
                              Spacer(),
          
                              Padding(
                                padding: const EdgeInsets.only(right: 5),
                                child: IconButton(
                                  icon: Icon(
                                    FavoriteManager.isFavorite({
                                      'name': court_C,
                                      'env': env_1,
                                      'benefit': Benefit_3,
                                      'price': price_3,
                                      'image': 'assets/images/court_3.png',
                                    })
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: FavoriteManager.isFavorite({
                                      'name': court_C,
                                      'env': env_1,
                                      'benefit': Benefit_3,
                                      'price': price_3,
                                      'image': 'assets/images/court_3.png',
                                    })
                                        ? Colors.pink
                                        : Colors.black,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      FavoriteManager.toggleFavorite({
                                        'name': court_C,
                                        'env': env_1,
                                        'benefit': Benefit_3,
                                        'price': price_3,
                                        'image': 'assets/images/court_3.png',
                                      });
                                    });
                                  },
                                ),
                              ),
          
                              // Tombol Select
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  backgroundColor: Colors.black,
                                ),
                                onPressed: () {
                                _setCourtC();
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => PackageDuration(court: court, price: price, env: env, benefit: benefit),
                                    ),
                                  );
                                },
                                child: Text(
                                  "Select",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          
              SizedBox(height: 20),
          
              // Card 4
              Card(
                elevation: 4,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                      child: Image.asset(
                        'assets/images/court_4.png',
                        height: 240,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
          
                    Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Nama + rating
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                court_D,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              Row(
                                children: [
                                  Icon(Icons.star, color: Colors.amber, size: 18),
                                  SizedBox(width: 4),
                                  Text("4.6"),
                                ],
                              ),
                            ],
                          ),
          
                          SizedBox(height: 6),
          
                          // Detail fasilitas
                          Text(
                            "$env_2 • $Benefit_4",
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 13,
                            ),
                          ),
          
                          SizedBox(height: 10),
          
                          Row(
                            children: [
                              // Harga
                              Text(
                                "Rp ${NumberFormat('#,###', 'id_ID').format(price_4)}/hour",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
          
                              Spacer(),
          
                              Padding(
                                padding: const EdgeInsets.only(right: 5),
                                child: IconButton(
                                  icon: Icon(
                                    FavoriteManager.isFavorite({
                                      'name': court_D,
                                      'env': env_2,
                                      'benefit': Benefit_4,
                                      'price': price_4,
                                      'image': 'assets/images/court_4.png',
                                    })
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: FavoriteManager.isFavorite({
                                      'name': court_D,
                                      'env': env_1,
                                      'benefit': Benefit_4,
                                      'price': price_4,
                                      'image': 'assets/images/court_4.png',
                                    })
                                        ? Colors.pink
                                        : Colors.black,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      FavoriteManager.toggleFavorite({
                                        'name': court_D,
                                        'env': env_1,
                                        'benefit': Benefit_4,
                                        'price': price_4,
                                        'image': 'assets/images/court_4.png',
                                      });
                                    });
                                  },
                                ),
                              ),
          
                              // Tombol Select
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  backgroundColor: Colors.black,
                                ),
                                onPressed: () {
                                _setCourtD();
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => PackageDuration(court: court, price: price, env: env, benefit: benefit),
                                    ),
                                  );
                                },
                                child: Text(
                                  "Select",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          
              SizedBox(height: 20),
          
              // Card 5
              Card(
                elevation: 4,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                      child: Image.asset(
                        'assets/images/court_5.png',
                        height: 240,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
          
                    Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Nama + rating
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                court_E,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              Row(
                                children: [
                                  Icon(Icons.star, color: Colors.amber, size: 18),
                                  SizedBox(width: 4),
                                  Text("4.5"),
                                ],
                              ),
                            ],
                          ),
          
                          SizedBox(height: 6),
          
                          // Detail fasilitas
                          Text(
                            "$env_1 • $Benefit_5",
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 13,
                            ),
                          ),
          
                          SizedBox(height: 10),
          
                          Row(
                            children: [
                              // Harga
                              Text(
                                "Rp ${NumberFormat('#,###', 'id_ID').format(price_5)}/hour",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
          
                              Spacer(),
          
                              Padding(
                                padding: const EdgeInsets.only(right: 5),
                                child: IconButton(
                                  icon: Icon(
                                    FavoriteManager.isFavorite({
                                      'name': court_E,
                                      'env': env_2,
                                      'benefit': Benefit_5,
                                      'price': price_5,
                                      'image': 'assets/images/court_5.png',
                                    })
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: FavoriteManager.isFavorite({
                                      'name': court_E,
                                      'env': env_2,
                                      'benefit': Benefit_5,
                                      'price': price_5,
                                      'image': 'assets/images/court_5.png',
                                    })
                                        ? Colors.pink
                                        : Colors.black,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      FavoriteManager.toggleFavorite({
                                        'name': court_E,
                                        'env': env_2,
                                        'benefit': Benefit_5,
                                        'price': price_5,
                                        'image': 'assets/images/court_5.png',
                                      });
                                    });
                                  },
                                ),
                              ),
          
                              // Tombol Select
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  backgroundColor: Colors.black,
                                ),
                                onPressed: () {
                                _setCourtE();
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => PackageDuration(court: court, price: price, env: env, benefit: benefit),
                                    ),
                                  );
                                },
                                child: Text(
                                  "Select",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
