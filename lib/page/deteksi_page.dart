import 'dart:io';
import 'package:deteksinanas/home_page.dart';
import 'package:flutter/material.dart';
import 'package:tflite/tflite.dart';
import 'package:image_picker/image_picker.dart';
import 'package:deteksinanas/page/solusi_screen.dart'; // import halaman solusi
import 'package:deteksinanas/model/list_pyt.dart';

class DeteksiPageState extends StatefulWidget {
  @override
  _DeteksiPageState createState() => _DeteksiPageState();
}

class _DeteksiPageState extends State<DeteksiPageState> {
  bool _loading = true;
  late File _image;
  List _output = [];
  final picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    loadModel().then((value) {
      setState(() {});
    });
  }

  @override
  void dispose() {
    super.dispose();
    Tflite.close();
  }

  classifyImage(File image) async {
    var output = await Tflite.runModelOnImage(
      path: image.path,
      numResults: 3,
      threshold: 0.75,
      imageMean: 127.5,
      imageStd: 127.5,
    );

    setState(() {
      if (output == null ||
          output.isEmpty ||
          output.every((element) => element['confidence'] < 0.50)) {
        _output = [
          {'label': 'Tidak Teridentifikasi', 'confidence': 0.0}
        ];
      } else {
        _output = output;
      }
      _loading = false;
    });
  }

  loadModel() async {
    await Tflite.loadModel(
      model: 'assets/model_unquant.tflite',
      labels: 'assets/labels.txt',
    );
  }

  pickImage() async {
    var image = await picker.pickImage(source: ImageSource.camera);
    if (image == null) return;

    setState(() {
      _image = File(image.path);
      _loading = true;
    });
    classifyImage(_image);
  }

  pickGalleryImage() async {
    var image = await picker.pickImage(source: ImageSource.gallery);
    if (image == null) return;

    setState(() {
      _image = File(image.path);
      _loading = true;
    });
    classifyImage(_image);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        constraints: BoxConstraints.expand(),
        child: Container(
          alignment: Alignment.center,
          padding: EdgeInsets.all(30),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                child: Center(
                  child: _loading == false
                      ? null
                      : Container(
                          child: Column(
                            children: [
                              Container(
                                margin: const EdgeInsets.all(10),
                                height: MediaQuery.of(context).size.width * 0.6,
                                width: MediaQuery.of(context).size.width * 0.6,
                                color: Color.fromRGBO(217, 217, 217, 1),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.asset(
                                    'assets/takephoto.png',
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              Container(
                                child: Column(
                                  children: [
                                    GestureDetector(
                                      onTap: pickImage,
                                      child: Container(
                                        width: 250,
                                        height: 45,
                                        margin: const EdgeInsets.all(10),
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          color: Color(0xFF9EB23B),
                                        ),
                                        child: const Text(
                                          'AKSES KAMERA',
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w600),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 1),
                                    GestureDetector(
                                      onTap: pickGalleryImage,
                                      child: Container(
                                        width: 250,
                                        height: 45,
                                        margin: const EdgeInsets.all(10),
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          color: Color(0xFF9EB23B),
                                        ),
                                        child: const Text(
                                          'PILIH DARI GALERI',
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w600),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                ),
              ),
              Container(
                child: Center(
                  child: _loading == true
                      ? null
                      : Container(
                          child: Column(
                            children: [
                              Container(
                                margin: const EdgeInsets.all(10),
                                height: MediaQuery.of(context).size.width * 0.6,
                                width: MediaQuery.of(context).size.width * 0.6,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.file(
                                    _image,
                                    fit: BoxFit.fill,
                                  ),
                                ),
                              ),
                              _output.isNotEmpty
                                  ? Text(
                                      '${_output[0]['label']}',
                                      style: TextStyle(
                                          color: Color.fromARGB(255, 35, 7, 7),
                                          fontSize: 18,
                                          fontFamily: 'Staatliches',
                                          fontWeight: FontWeight.bold),
                                    )
                                  : Container(),
                              Container(
                                child: (_output.isNotEmpty &&
                                        _output[0]['label'] == "Layu Mealybug")
                                    ? Column(
                                        children: [
                                          Container(
                                            padding: EdgeInsets.all(10),
                                            child: Center(
                                                child: Text(
                                                    "Disebabkan oleh virus Pineapple mealybug wilt-associated virus (PMWaV)",
                                                    style: TextStyle(
                                                      fontFamily: 'Oxygen',
                                                      fontSize: 12,
                                                    ),
                                                    textAlign:
                                                        TextAlign.center)),
                                          ),
                                          SizedBox(
                                            height: 10,
                                          ),
                                          ElevatedButton(
                                            onPressed: () {
                                              var penyakit = dataPistectList
                                                  .firstWhere((element) =>
                                                      element.name ==
                                                      "Layu Mealybug");
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      SolusiScreen(
                                                          penyakit: penyakit),
                                                ),
                                              );
                                            },
                                            style: ElevatedButton.styleFrom(
                                              primary: Color(0xFF9EB23B),
                                              onPrimary: Colors.white,
                                              shape: RoundedRectangleBorder(),
                                              padding: EdgeInsets.zero,
                                            ),
                                            child: Container(
                                              width: 250,
                                              height: 45,
                                              padding: const EdgeInsets.all(10),
                                              alignment: Alignment.center,
                                              child: const Text(
                                                'PENANGGULANGAN',
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                            ),
                                          ),
                                          ButtonReset()
                                        ],
                                      )
                                    : (_output.isNotEmpty &&
                                            _output[0]['label'] ==
                                                "Bercak Daun")
                                        ? Column(
                                            children: [
                                              Container(
                                                padding: EdgeInsets.all(10),
                                                child: Center(
                                                  child: Text(
                                                      "Disebabkan oleh berbagai jenis jamur, seperti Curvularia lunata, Colletotrichum musae, dan Fusarium moniliforme",
                                                      style: TextStyle(
                                                        fontFamily: 'Oxygen',
                                                        fontSize: 12,
                                                      ),
                                                      textAlign:
                                                          TextAlign.center),
                                                ),
                                              ),
                                              SizedBox(
                                                height: 10,
                                              ),
                                              ElevatedButton(
                                                onPressed: () {
                                                  var penyakit = dataPistectList
                                                      .firstWhere((element) =>
                                                          element.name ==
                                                          "Bercak Daun");
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (context) =>
                                                          SolusiScreen(
                                                              penyakit:
                                                                  penyakit),
                                                    ),
                                                  );
                                                },
                                                style: ElevatedButton.styleFrom(
                                                  primary: Color(0xFF9EB23B),
                                                  onPrimary: Colors.white,
                                                  shape:
                                                      RoundedRectangleBorder(),
                                                  padding: EdgeInsets.zero,
                                                ),
                                                child: Container(
                                                  width: 250,
                                                  height: 45,
                                                  padding:
                                                      const EdgeInsets.all(10),
                                                  alignment: Alignment.center,
                                                  child: const Text(
                                                    'PENANGGULANGAN',
                                                    style: TextStyle(
                                                        color: Colors.white,
                                                        fontWeight:
                                                            FontWeight.bold),
                                                  ),
                                                ),
                                              ),
                                              ButtonReset()
                                            ],
                                          )
                                        : (_output.isNotEmpty &&
                                                _output[0]['label'] ==
                                                    "Tidak Teridentifikasi")
                                            ? Column(
                                                children: [
                                                  Container(
                                                    padding: EdgeInsets.all(10),
                                                    child: Center(
                                                      child: Text(
                                                          "Penyakit tidak teridentifikasi. Silakan coba lagi dengan gambar lain atau konsultasikan dengan ahli.",
                                                          style: TextStyle(
                                                            fontFamily:
                                                                'Oxygen',
                                                            fontSize: 12,
                                                          ),
                                                          textAlign:
                                                              TextAlign.center),
                                                    ),
                                                  ),
                                                  ElevatedButton(
                                                    onPressed: () {
                                                      setState(() {
                                                        _loading = true;
                                                      });
                                                    },
                                                    style: ElevatedButton
                                                        .styleFrom(
                                                      primary:
                                                          Color(0xFF9EB23B),
                                                      onPrimary: Colors.white,
                                                      shape:
                                                          RoundedRectangleBorder(),
                                                      padding: EdgeInsets.zero,
                                                    ),
                                                    child: Container(
                                                      width: 250,
                                                      height: 45,
                                                      padding:
                                                          const EdgeInsets.all(
                                                              10),
                                                      alignment:
                                                          Alignment.center,
                                                      child: const Text(
                                                        'COBA LAGI',
                                                        style: TextStyle(
                                                            color: Colors.white,
                                                            fontWeight:
                                                                FontWeight
                                                                    .bold),
                                                      ),
                                                    ),
                                                  ),
                                                  ButtonReset()
                                                ],
                                              )
                                            : Container(),
                              ),
                            ],
                          ),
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

class ButtonReset extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => MainPageState()),
          );
        },
        child: Container(
          width: 250,
          height: 45,
          margin: const EdgeInsets.all(10),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Color(0xFF9EB23B),
          ),
          child: const Text(
            'RESET',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
          ),
        ),
      ),
    );
  }
}
