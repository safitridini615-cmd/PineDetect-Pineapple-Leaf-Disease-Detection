import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:deteksinanas/model/list_pyt.dart';

class SolusiScreen extends StatefulWidget {
  final DataPistect penyakit;

  const SolusiScreen({Key? key, required this.penyakit}) : super(key: key);

  @override
  _SolusiScreenState createState() => _SolusiScreenState();
}

class _SolusiScreenState extends State<SolusiScreen>
    with SingleTickerProviderStateMixin {
  late TabController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff9EB23B),
        elevation: 0.0,
        iconTheme: IconThemeData(
          color: Color.fromARGB(255, 255, 255, 255), //change your color here
        ),
        title: Text("Detail Penyakit",
            style: TextStyle(fontFamily: 'Staatliches')),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Stack(
              children: <Widget>[
                Image.asset(widget.penyakit.imageAsset),
              ],
            ),
            Container(
              margin: const EdgeInsets.only(top: 16.0),
              child: Text(
                widget.penyakit.name,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 25.0,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Staatliches'),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                widget.penyakit.desks,
                textAlign: TextAlign.justify,
                style: const TextStyle(fontSize: 15.0, fontFamily: 'Oxygen'),
              ),
            ),
            Container(
              height: 50,
              child: TabBar(
                controller: _controller,
                labelColor: Color.fromARGB(255, 0, 0, 0),
                labelStyle: TextStyle(
                    fontWeight: FontWeight.bold, fontFamily: 'Oxygen'),
                indicatorColor: Color.fromARGB(255, 34, 36, 34),
                tabs: [
                  Tab(
                    text: "Ciri-Ciri",
                  ),
                  Tab(
                    text: "Solusi",
                  ),
                ],
              ),
            ),
            Container(
              height: 300,
              child: TabBarView(
                controller: _controller,
                children: [
                  //Ciri-Ciri
                  Container(
                    padding: EdgeInsets.all(10),
                    child: ListView.builder(
                      itemCount: widget.penyakit.ciri.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          leading: Text('${index + 1}.'),
                          title: Text(
                            widget.penyakit.ciri[index],
                            style: TextStyle(
                                fontSize: 15,
                                height: 1.5,
                                fontFamily: 'Oxygen'),
                            textAlign: TextAlign.justify,
                          ),
                        );
                      },
                    ),
                  ),
                  //Solusi
                  Container(
                    padding: EdgeInsets.all(10),
                    child: ListView.builder(
                      itemCount: widget.penyakit.solusi.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          leading: Text('${index + 1}.'),
                          title: Text(
                            widget.penyakit.solusi[index],
                            style: TextStyle(
                                fontSize: 15,
                                height: 1.5,
                                fontFamily: 'Oxygen'),
                            textAlign: TextAlign.justify,
                          ),
                        );
                      },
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
