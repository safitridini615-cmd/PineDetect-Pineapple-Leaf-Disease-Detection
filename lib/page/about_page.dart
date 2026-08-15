import 'package:flutter/material.dart';

class AboutPageState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF9EB23B),
        elevation: 0.0,
        iconTheme: IconThemeData(
          color: Colors.white,
        ),
        title: Text("Tentang Aplikasi"),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            SizedBox(height: 20), // Adjusted the top space
            LogoSection(),
            AppNameSection(), // Moved AppNameSection below the LogoSection
            SizedBox(height: 20), // Reduced the space between logo and app name
            DescriptionSection(),
            SizedBox(
                height:
                    20), // Reduced the space between app name and description
          ],
        ),
      ),
    );
  }
}

class LogoSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 32),
      height: 150, // Adjusted the height to make it smaller
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/logo_nanas.png'),
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}

class DescriptionSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.grey[200],
      ),
      child: Text(
        'Aplikasi PineDetect Merupakan aplikasi berbasis android yang dapat mendeteksi penyakit tanaman nanas melalui citra daun menggunakan Machine Learning',
        style: TextStyle(
          fontSize: 15,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}

class AppNameSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 32),
      child: Text(
        'PineDetect',
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Color(0xFF7E9510),
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
