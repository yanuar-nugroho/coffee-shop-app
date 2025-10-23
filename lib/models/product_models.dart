class Product {
  String name;
  String price;
  String img;
  String description;
  String code;

  Product({this.code, this.name, this.img, this.price, this.description});

  Product.fromJson(Map<String, dynamic> json) {
    this.name = json['name'];
    this.description = json['description'];
    this.img = json['img'];
    this.price = json['price'];
    this.code = json['code'];
  }
}
