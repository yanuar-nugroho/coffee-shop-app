import 'package:appshop/helpers/helper.dart';
import 'package:appshop/models/product_models.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ProductCard extends StatelessWidget {
  final VoidCallback onTap;
  final double width;
  final double height;
  final double radius;
  final Product product;

  ProductCard({this.onTap, this.width, this.radius, this.height, this.product});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
            boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 10)],
            borderRadius: BorderRadius.circular(radius)),
        child: Column(
          children: [
            Container(
              height: height * 0.65,
              width: width,
              decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(radius),
                      topRight: Radius.circular(radius))),
              child: Image.network(
                product.img,
                fit: BoxFit.cover,
              ),
            ),
            Container(
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  borderRadius: BorderRadius.only(
                      bottomRight: Radius.circular(radius),
                      bottomLeft: Radius.circular(radius))),
              height: height * 0.35,
              width: width,
              alignment: Alignment.center,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    product.name,
                    style: TextStyle(fontSize: 18, color: Colors.white),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    Helper().price(int.parse(product.price)),
                    style: TextStyle(color: Colors.white),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
