import 'package:appshop/pages/product_detail.dart';
import 'package:flutter/material.dart';
import 'package:appshop/components/favorite_product_component.dart';
import 'package:appshop/providers/favorite_provider.dart';
import 'package:appshop/providers/cart_provider.dart';
import 'package:provider/provider.dart';
import 'package:appshop/models/cart_model.dart';

class FavoritePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final favoriteProvider = Provider.of<FavoriteProvider>(context);
    final cartProvider = Provider.of<CartProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Favorit"),
      ),
      body: ListView.builder(
        itemBuilder: (context, i) {
          print(
              "favorites: ${favoriteProvider.favorites.values.toList().length}");
          return SimpleProductComponent(
              product: favoriteProvider.favorites.values.toList()[i],
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (ctx) => ProductDetail(
                              product:
                                  favoriteProvider.favorites.values.toList()[i],
                              buy: () {},
                              addCart: () {
                                cartProvider.addProduct(
                                  ProductCart(
                                      product: favoriteProvider.favorites.values
                                          .toList()[i],
                                      qty: 1,
                                      totalPrice: int.parse(favoriteProvider
                                              .favorites.values
                                              .toList()[i]
                                              .price) *
                                          1),
                                );
                                Navigator.pop(context);
                              },
                            )));
              });
        },
        itemCount: favoriteProvider.favorites.values.toList().length,
      ),
    );
  }
}
