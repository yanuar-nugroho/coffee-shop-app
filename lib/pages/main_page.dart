import 'package:appshop/components/social_login_component.dart';
import 'package:appshop/pages/home_page.dart';
import 'package:appshop/pages/pages.dart';
import 'package:flutter/material.dart';
// import 'package:ener_design/ener_design.dart';
import 'package:google_fonts/google_fonts.dart';

class MyHomePage extends StatefulWidget {
  MyHomePage({Key key, this.title}) : super(key: key);

  final String title;

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
        body: Stack(
      children: [
        Container(
          height: MediaQuery.of(context).size.height * 0.4,
          decoration: BoxDecoration(
            // color: Theme.of(context).primaryColor,
            borderRadius: BorderRadius.only(bottomRight: Radius.circular(100)),
          ),
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Container(),
            Container(
                height: 250,
                width: 250,
                decoration: BoxDecoration(
                    // color: Colors.grey[100],
                    // gradient: LinearGradient(
                    //     begin: Alignment.topLeft,
                    //     end: Alignment.bottomRight,
                    //     colors: [Colors.lightBlueAccent, Colors.blue]),
                    // border: Border.all(width: 10, color: Colors.grey[800]),
                    // borderRadius: BorderRadius.circular(1000),
                    ),
                // child: Icon(
                //   Icons.restaurant_menu,
                //   size: 150,
                //   color: Colors.grey[800],
                // ),
                child: Image.network(
                  "https://i.dlpng.com/static/png/1282123-chef-png-chef-png-331_372_preview.png",
                  height: 300,
                  width: 300,
                )),
            Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SocialButtonComponent(
                      onTap: () {
                        print("Pressed");
                        Navigator.pushReplacement(context,
                            MaterialPageRoute(builder: (ctx) => Pages(0)));
                      },
                      borderRadius: 50,
                      offsetX: 4,
                      offsetY: 4,
                      height: 80,
                      width: 350,
                      textStyle: GoogleFonts.poppins(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.w500),
                      label: "Login Menggunakan Google",
                      backgroundColor: Colors.white,
                      shadowColor: Colors.grey[400],
                      blurRadius: 6,
                      icon: Image.network(
                        "https://cdn.icon-icons.com/icons2/2119/PNG/512/google_icon_131222.png",
                        height: 30,
                        width: 30,
                      )),
                  SizedBox(
                    height: 20,
                  ),
                  SocialButtonComponent(
                      onTap: () {
                        print("Pressed");
                      },
                      borderRadius: 50,
                      offsetX: 4,
                      offsetY: 4,
                      height: 80,
                      width: 350,
                      textStyle: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w500),
                      label: "Login Menggunakan Facebook",
                      backgroundColor: Color(0xff3A559F),
                      shadowColor: Colors.grey[400],
                      blurRadius: 6,
                      icon: Image.network(
                        "https://cdn1.iconfinder.com/data/icons/logotypes/32/square-facebook-512.png",
                        height: 30,
                        width: 30,
                      )),
                ],
              ),
            )
          ],
        ),
      ],
    ));
  }
}
