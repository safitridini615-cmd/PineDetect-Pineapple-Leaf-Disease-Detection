import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:deteksinanas/model/list_pyt.dart';

// var informationTextStyle = const TextStyle(fontFamily: 'Oxygen');

class DetailScreen extends StatefulWidget {
  final DataPistect listPyt;
  const DetailScreen({Key? key, required this.listPyt}) : super(key: key);
  @override
  _DetailScreenState createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen>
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
        title: Text("Detail Penyakit"),
        // centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Stack(
              children: <Widget>[
                Image.asset(widget.listPyt.imageAsset),
              ],
            ),
            Container(
              margin: const EdgeInsets.only(top: 16.0),
              child: Text(
                widget.listPyt.name,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 25.0, fontWeight: FontWeight.bold),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                widget.listPyt.description,
                textAlign: TextAlign.justify,
                style: const TextStyle(
                  fontSize: 15.0,
                ),
              ),
            ),
            Container(
              height: 50,
              child: TabBar(
                controller: _controller,
                labelColor: Color.fromARGB(255, 0, 0, 0),
                labelStyle: TextStyle(
                  fontWeight: FontWeight.bold,
                  // menambahkan tebal pada teks
                ),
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
                    child: ListView(
                      children:
                          List.generate(widget.listPyt.ciri.length, (index) {
                        String ciriTanaman = widget.listPyt.ciri[index];
                        return ListTile(
                          leading: Text('${index + 1}.'),
                          title: Text(
                            "${ciriTanaman}",
                            style: TextStyle(
                              fontSize: 15,
                              height: 1.5,
                            ),
                            textAlign: TextAlign.justify,
                          ),
                        );
                      }),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(10),
                    child: ListView(
                      children:
                          List.generate(widget.listPyt.solusi.length, (index) {
                        String solusiTanaman = widget.listPyt.solusi[index];
                        return ListTile(
                          leading: Text('${index + 1}.'),
                          title: Text(
                            "${solusiTanaman}",
                            style: TextStyle(
                              fontSize: 15,
                              height: 1.5,
                            ),
                            textAlign: TextAlign.justify,
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
            // SizedBox(
            //   height: 150,
            //   child: ListView(
            //     scrollDirection: Axis.horizontal,
            //     children: widget.place.imageUrls.map((url) {
            //       return Padding(
            //         padding: const EdgeInsets.all(4.0),
            //         child: ClipRRect(
            //           borderRadius: BorderRadius.circular(10),
            //           child: Image.network(url),
            //         ),
            //       );
            //     }).toList(),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
