import 'package:appshop/components/appbar_component.dart';
import 'package:appshop/helpers/helper.dart';
import 'package:appshop/models/product_models.dart';
import 'package:appshop/pages/success_page.dart';
import 'package:appshop/providers/favorite_provider.dart';
import 'package:flutter/material.dart';
import 'package:appshop/components/button_component.dart';
import 'package:provider/provider.dart';

class ProductDetail extends StatelessWidget {
  Product product;
  VoidCallback addCart, buy;
  ProductDetail({this.product, this.addCart, this.buy});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBarSearch(), body: ProductDetailPage(product, addCart, buy));
  }
}

class ProductDetailPage extends StatelessWidget {
  Product product;
  VoidCallback addCart, buy;
  ProductDetailPage(this.product, this.addCart, this.buy);
  @override
  Widget build(BuildContext context) {
    final favoriteProvider = Provider.of<FavoriteProvider>(context);
    return Stack(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 200,
              width: double.infinity,
              child: Image.network(
                product.img,
                fit: BoxFit.cover,
              ),
            ),
            Container(
              padding: EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        Helper().price(int.parse(product.price)),
                        style: TextStyle(
                            fontSize: 28, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        product.name,
                        style: TextStyle(
                            fontSize: 22, fontWeight: FontWeight.w400),
                      ),
                    ],
                  ),
                  IconButton(
                    icon: Icon(
                      favoriteProvider.isContain(product) ? Icons.favorite : Icons.favorite_outline,
                      color: Theme.of(context).primaryColor,
                    ),
                    onPressed: () {
                      favoriteProvider.addFavorite(
                          product: product, context: context);
                    },
                  )
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(10),
              child: Text(
                "Deskripsi",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
            ),
            Container(
              padding: EdgeInsets.all(10),
              child: Text(
                product.description,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w400),
              ),
            )
          ],
        ),
        Positioned(
          // top: 10,
          bottom: 0,
          child: Container(
            height: 100,
            width: MediaQuery.of(context).size.width * 1,
            decoration: BoxDecoration(color: Colors.white, boxShadow: [
              BoxShadow(
                  color: Colors.grey, blurRadius: 10, offset: Offset(0, -4))
            ]),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ButtonComponent(
                  label: "Beli Langsung",
                  width: 200,
                  bgColor: Colors.blue,
                  fontColor: Colors.white,
                  onTap: buy,
                ),
                ButtonComponent(
                    onTap: addCart,
                    label: "Tambah Kedalam Keranjang",
                    fontSize: 15,
                    fontColor: Colors.white,
                    width: 200,
                    bgColor: Colors.lightBlue),
              ],
            ),
          ),
        )
      ],
    );
  }
}
