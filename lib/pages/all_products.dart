import 'package:appshop/components/category_card_component.dart';
import 'package:appshop/components/product_component.dart';
import 'package:appshop/components/appbar_component.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:appshop/providers/home_provider.dart';
import 'package:appshop/providers/cart_provider.dart';
import 'package:appshop/models/cart_model.dart';
import 'package:appshop/pages/product_detail.dart';

class AllProducts extends StatefulWidget {
  @override
  _AllProductsState createState() => _AllProductsState();
}

class _AllProductsState extends State<AllProducts> {
  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<HomeProvider>(context);
    final cartProvider = Provider.of<CartProvider>(context);
    return Scaffold(
        appBar: AppBarSearch(),
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: SizedBox(
                height: 10,
              ),
            ),
            SliverToBoxAdapter(
              child: Container(
                height: 90,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 10,
                  itemBuilder: (context, i) => Padding(
                    child: CategoryCardComponent(
                      icon: Icon(Icons.fastfood),
                    ),
                    padding: EdgeInsets.all(10),
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 10,
              ),
            ),
            SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, childAspectRatio: 1 / 1.56),
              delegate: SliverChildBuilderDelegate(
                  (context, i) => Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ProductCard(
                            product: homeProvider.product[i],
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (ctx) => ProductDetail(
                                    product: homeProvider.product[i],
                                    buy: () {},
                                    addCart: () {
                                      cartProvider.addProduct(
                                        ProductCart(
                                            product: homeProvider.product[i],
                                            qty: 1,
                                            totalPrice: int.parse(homeProvider
                                                    .product[i].price) *
                                                1),
                                      );
                                      Navigator.pop(context);
                                    },
                                  ),
                                ),
                              );
                            },
                            width: 150,
                            radius: 5,
                            height: 200),
                      ),
                  childCount: homeProvider.product.length),
            )
          ],
        ));
  }
}
