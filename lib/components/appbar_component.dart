import 'package:flutter/material.dart';
import 'package:appshop/pages/cart_page.dart';
import 'package:appshop/pages/favorite_page.dart';

class AppBarSearch extends StatefulWidget implements PreferredSizeWidget {
  AppBarSearch() : preferredSize = Size.fromHeight(80);
  @override
  final Size preferredSize;

  @override
  _AppBarSearchState createState() => _AppBarSearchState();
}

class _AppBarSearchState extends State<AppBarSearch> {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      iconTheme: Theme.of(context).iconTheme,
      toolbarHeight: 80,
      title: Container(
        padding: EdgeInsets.symmetric(horizontal: 10),
        alignment: Alignment.center,
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(50)),
        child: TextField(
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
              border: InputBorder.none, hintText: "Sedang Cari Apa?"),
        ),
      ),
      actions: [
        IconButton(
          icon: Icon(Icons.shopping_cart),
          onPressed: () {
            Navigator.push(
                context, MaterialPageRoute(builder: (ctx) => CartPage()));
          },
        ),
        IconButton(
          icon: Icon(Icons.favorite),
          onPressed: () {
            Navigator.push(
                context, MaterialPageRoute(builder: (ctx) => FavoritePage()));
          },
        )
      ],
    );
  }
}
