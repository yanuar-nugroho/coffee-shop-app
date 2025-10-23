import 'package:appshop/models/product_models.dart';

class ProductCart {
  Product product;
  int totalPrice;
  int qty;

  ProductCart({this.product, this.totalPrice, this.qty});
}
