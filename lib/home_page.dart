import 'package:flutter/material.dart';
import 'package:deteksinanas/constant.dart';
import 'package:deteksinanas/page/about_page.dart';
import 'package:deteksinanas/page/deteksi_page.dart';
import 'package:deteksinanas/page/home_page.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:deteksinanas/page/list.dart';
import 'package:deteksinanas/page/list_pn.dart';
import 'main.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Pineaple Detection',
        theme: ThemeData(
            scaffoldBackgroundColor: kBackgroundColor,
            fontFamily: "Poppins",
            textTheme: TextTheme(
              bodyText1: TextStyle(color: kBodyTextColor),
            )),
        home: SplashScreen(),
        routes: {
          '/list': (context) => Penanggulangan(),
          '/awal': (context) => MainPageState(),
        });
  }
}

class MainPageState extends StatefulWidget {
  static var routeName;

  @override
  State<MainPageState> createState() => _MainPageState();
}

class _MainPageState extends State<MainPageState> {
  int currentIndex = 0;
  final screens = [
    How(),
    DeteksiPageState(),
    ListPenyakit(),
    AboutPageState(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (Index) => setState(() => currentIndex = Index),
        selectedItemColor: Colors.white,
        selectedLabelStyle: TextStyle(fontWeight: FontWeight.w600),
        unselectedLabelStyle: TextStyle(fontWeight: FontWeight.w600),
        unselectedItemColor: Colors.white70,
        type: BottomNavigationBarType.fixed,

        backgroundColor: Color(0xff9EB23B),
        //showSelectedLabels: ,
        //showUnselectedLabels: ,
        items: [
          BottomNavigationBarItem(
            icon: Icon(FontAwesomeIcons.house),
            label: 'Home',
            backgroundColor: Colors.white,
          ),
          BottomNavigationBarItem(
            icon: Icon(FontAwesomeIcons.seedling),
            label: 'Deteksi',
          ),
          BottomNavigationBarItem(
            icon: Icon(FontAwesomeIcons.clipboardList),
            label: 'List',
          ),
          BottomNavigationBarItem(
            icon: Icon(FontAwesomeIcons.circleExclamation),
            label: 'About',
          ),
        ],
      ),
    );
  }
}
