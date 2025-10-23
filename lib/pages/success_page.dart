import 'package:appshop/components/social_login_component.dart';
import 'package:flutter/material.dart';
// import 'package:ener_design/ener_design.dart';

class SusseccPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Container(height: 200, width: 200, color: Colors.grey),
          Container(
            alignment: Alignment.center,
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Center(
              child: Text(
                "Selamat, Pesananan Anda sedang disiapkan, Admin kami akan segera menghubungi anda terkait pemesanan anda",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          ButtonComponent(
            label: "Belanja Lagi",
            fontColor: Colors.white,
            radius: 50,
            height: 70,
          )
        ],
      ),
    );
  }
}
