import 'package:appshop/pages/all_products.dart';
import 'package:appshop/pages/favorite_page.dart';
import 'package:appshop/pages/home_page.dart';
import 'package:appshop/pages/profile_page.dart';
import 'package:appshop/pages/transaction_page.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class Pages extends StatefulWidget {
  int currentPage;
  Pages(this.currentPage);
  @override
  _PagesState createState() => _PagesState();
}

class _PagesState extends State<Pages> {
  List body = [
    HomePage(),
    AllProducts(),
    TransactionPage(),
    FavoritePage(),
    ProfilePage(),
  ];

  // int currentPage = 0;

  void onTapped(int index) {
    setState(() {
      widget.currentPage = index;
    });
    print(widget.currentPage);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: body[widget.currentPage],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Theme.of(context).primaryColor,
        selectedItemColor: Colors.white,
        unselectedItemColor: Color(0xFFA5ECD7),
        onTap: onTapped,
        currentIndex: widget.currentPage,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Beranda"),
          BottomNavigationBarItem(
              icon: Icon(Icons.dashboard), label: "Semua Produk"),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_bag), label: "Transaksi"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favorit"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
        ],
      ),
    );
  }
}
