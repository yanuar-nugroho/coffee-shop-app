import 'package:appshop/models/product_models.dart';

class Transaction {
  String id;
  String invoice;
  List<Product> products;
  String date;
  String status;
  String total_price;
  String discount;
  String subtotal_price;

  Transaction({
    this.id,
    this.date,
    this.discount,
    this.invoice,
    this.products,
    this.status,
    this.subtotal_price,
    this.total_price,
  });

  Transaction.fromJson(Map<String, dynamic> json) {
    this.id = json['id'];
    this.date = json['date'];
    this.discount = json['discount'];
    this.invoice = json['invoice'];
    this.status = json['status'];
    this.total_price = json['total_price'];
    this.subtotal_price = json['subtotal_price'];

    List<Product> temp = [];
    for (var item in json['products']) {
      temp.add(Product.fromJson(item));
    }
    this.products = temp;
  }
}
