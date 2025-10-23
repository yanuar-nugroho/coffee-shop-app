import 'package:flutter/material.dart';
import 'package:appshop/models/product_models.dart';
import 'package:appshop/helpers/helper.dart';

class SimpleProductComponent extends StatelessWidget {
  SimpleProductComponent({this.onTap, @required this.product});

  final VoidCallback onTap;
  final Product product;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  height: 60,
                  width: 60,
                  color: Colors.grey,
                  child: Image.network(
                    product.img,
                    fit: BoxFit.cover,
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(left: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(product.name),
                      Text(Helper().price(int.parse(product.price)))
                    ],
                  ),
                ),
              ],
            ),
            Container(
              child: Icon(Icons.favorite, color: Theme.of(context).primaryColor),
            )
          ],
        ),
      ),
    );
  }
}
