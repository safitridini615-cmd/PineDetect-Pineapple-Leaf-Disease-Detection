import 'package:flutter/material.dart';

class How extends StatefulWidget {
  @override
  _HowState createState() => _HowState();
}

class _HowState extends State<How> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Cara Penggunaan',
          style: const TextStyle(
            fontSize: 18,
            fontFamily: 'Oxygen',
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Color(0xFF9EB23B),
        elevation: 0.0, // Menghilangkan shadow dari AppBar
      ),
      body: Container(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                margin: const EdgeInsets.only(bottom: 20),
                width: 250,
                height: 250,
                child: Image.asset(
                  'assets/images/easy.png',
                  width: 230,
                  height: 230,
                  fit: BoxFit.cover,
                ),
              ),
              Container(
                width: 223,
                height: 33,
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: Color(0xff9EB23B),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    "Cara Menggunakan Aplikasi",
                    style: TextStyle(
                      fontFamily: 'Oxygen',
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Container(
                width: 266,
                height: 119,
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Color(0xffD9D9D9),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '(1) Klik Tombol Home/Tombol Tengah\n\n(2) Lalu Pilih Akses Kamera Ataupun Galeri Perangkat Anda',
                  style: TextStyle(
                    fontSize: 13,
                    fontFamily: 'Oxygen',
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

void main() {
  runApp(MaterialApp(
    home: How(),
  ));
}
