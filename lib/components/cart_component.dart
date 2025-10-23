import 'package:appshop/helpers/helper.dart';
import 'package:appshop/models/cart_model.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CartComponent extends StatelessWidget {
  ProductCart productCart;
  VoidCallback remove, increase, decrease;

  CartComponent({this.productCart, this.decrease, this.increase, this.remove});
  @override
  Widget build(BuildContext context) {
    return Container(
        padding: EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Container(
              height: 50,
              width: 50,
              child: Image.network(productCart.product.img, fit: BoxFit.cover),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: MediaQuery.of(context).size.width * 0.3,
                  child: Text(productCart.product.name),
                ),
                Container(
                  width: MediaQuery.of(context).size.width * 0.3,
                  child: Text(
                      Helper().price(int.parse(productCart.product.price))),
                ),
              ],
            ),
            Container(
              alignment: Alignment.bottomCenter,
              child: Row(
                children: [
                  IconButton(
                      icon: Icon(Icons.delete),
                      onPressed: remove,
                      color: Colors.red),
                  SizedBox(
                    width: 20,
                  ),
                  IconButton(
                    icon: Icon(Icons.remove_circle),
                    color: Theme.of(context).primaryColor,
                    onPressed: productCart.qty <= 1 ? null : decrease,
                  ),
                  Column(
                    children: [Text(productCart.qty.toString())],
                  ),
                  IconButton(
                    color: Theme.of(context).primaryColor,
                    icon: Icon(Icons.add_circle),
                    onPressed: increase,
                  ),
                ],
              ),
            )
          ],
        ));
  }
}
