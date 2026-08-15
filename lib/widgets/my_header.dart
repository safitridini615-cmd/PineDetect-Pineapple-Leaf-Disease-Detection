import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:deteksinanas/constant.dart';
//import 'package:deteksinanas/info_screen.dart';

class MyHeader extends StatelessWidget {
  final String image;
  final String textTop;
  final String textBottom;
  const MyHeader({
    Key? key,
    required this.image,
    required this.textTop,
    required this.textBottom,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: MyClipper(),
      child: Container(
        padding: EdgeInsets.only(left: 40, top: 100, right: 20),
        height: 200,
        width: double.infinity,
        decoration: BoxDecoration(
          image: const DecorationImage(
            image: AssetImage("assets/images/easy.png"),
            opacity: 0.2,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Align(
            //   alignment: Alignment.topRight,
            //   child: GestureDetector(
            //       // onTap: () {
            //       //   Navigator.push(
            //       //     context,
            //       //     MaterialPageRoute(
            //       //       builder: (context) {
            //       //         return InfoScreen();
            //       //       },
            //       //     ),
            //       //   );
            //       // },
            //       child: SvgPicture.asset("assets/icons/menu.svg")),
            // ),
            SizedBox(
              height: 30,
            ),
            Expanded(
                child: Stack(
              children: <Widget>[
                // Image.asset(
                //   image,
                //   width: 150,
                //   fit: BoxFit.fitWidth,
                //   alignment: Alignment.topCenter,
                // ),
                Positioned(
                  top: 50,
                  left: 0,
                  child: Text(
                    "$textTop ",
                    style: kHeadingTextStyle.copyWith(
                        color: Color.fromARGB(255, 255, 255, 255),
                        fontSize: 24,
                        fontWeight: FontWeight.w400),
                  ),
                ),
                Positioned(
                  top: 50,
                  left: 0,
                  child: Text(
                    " \n$textBottom",
                    style: kHeadingTextStyle.copyWith(
                        color: Color.fromARGB(255, 255, 255, 255),
                        fontSize: 20,
                        fontWeight: FontWeight.w600),
                  ),
                ),
                Container(),
              ],
            )),
          ],
        ),
      ),
    );
  }
}

class MyClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(0, size.height - 80);
    path.quadraticBezierTo(
        size.width / 2, size.height, size.width, size.height - 80);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    //TODO: implement shouldReclip
    return false;
  }
}
