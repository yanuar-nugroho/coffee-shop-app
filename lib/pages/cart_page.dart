import 'package:appshop/components/button_component.dart';
import 'package:appshop/components/cart_component.dart';
import 'package:appshop/helpers/helper.dart';
import 'package:appshop/providers/cart_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    return Scaffold(
      appBar: AppBar(
        iconTheme: Theme.of(context).iconTheme,
        title: Text(
          "Keranjang",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            flex: 3,
            child: SingleChildScrollView(
                child: Column(
              children: List.generate(
                  cartProvider.products.values.toList().length,
                  (index) => CartComponent(
                        productCart:
                            cartProvider.products.values.toList()[index],
                        decrease: () {
                          cartProvider.decreaseQty(cartProvider.products.values
                              .toList()[index]
                              .product
                              .code);
                        },
                        increase: () {
                          cartProvider.increaseQty(cartProvider.products.values
                              .toList()[index]
                              .product
                              .code);
                        },
                        remove: () {
                          cartProvider.deleteProduct(cartProvider
                              .products.values
                              .toList()[index]
                              .product
                              .code);
                        },
                      )),
            )),
          ),
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
              alignment: Alignment.center,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(Helper().price(cartProvider.totalPrice)),
                  ButtonComponent(
                      label: "Checkout",
                      fontSize: 15,
                      fontColor: Colors.white,
                      width: 200,
                      bgColor: Colors.lightBlue),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
