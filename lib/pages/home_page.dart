import 'package:appshop/components/appbar_component.dart';
import 'package:appshop/components/carousel_component.dart';
import 'package:appshop/components/category_card_component.dart';
import 'package:appshop/components/product_component.dart';
import 'package:appshop/models/cart_model.dart';
import 'package:appshop/pages/cart_page.dart';
import 'package:appshop/pages/product_detail.dart';
import 'package:appshop/providers/cart_provider.dart';
import 'package:appshop/providers/home_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List banners = [
    "https://image-cdn.medkomtek.com/qo_jjJbWUKmJISKWNH55DX1hSmY=/1200x675/smart/klikdokter-media-buckets/medias/2308989/original/001020500_1572085751-Yakin-Daging-Merah-Buruk-untuk-Kesehatan-Cek-Faktanya-di-Sini-By-Jacek-Chabraszewski-Shutterstock_1457200706.jpg",
    "https://cdn1-production-images-kly.akamaized.net/viBpNIFZZnO_29K6g29BcHR1Kx4=/640x360/smart/filters:quality(75):strip_icc():format(jpeg)/kly-media-production/medias/2246793/original/034291200_1528711139-iStock-492787098.jpg",
    "https://cdn0-production-images-kly.akamaized.net/JaCGE-m8-3GFdL7STlb-5VWCVdE=/0x87:1079x695/640x360/filters:quality(75):strip_icc():format(jpeg)/kly-media-production/medias/2398568/original/075707300_1541141446-1.jpg",
    "https://cdn-2.tstatic.net/tribunnews/foto/bank/images/ilustrasi-sayuran.jpg",
    "https://static.republika.co.id/uploads/images/inpicture_slide/daging-merah-tanpa-lemak-_160730043230-343.jpg",
  ];

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<HomeProvider>(context);
    final cartProvider = Provider.of<CartProvider>(context);
    return Scaffold(
        appBar: AppBarSearch(),
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: CarouselComponent(
                categoryItems: banners,
              ),
            ),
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
                child: Padding(
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Produk",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Text("Lihat Semua"),
                  )
                ],
              ),
            )),
            SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, childAspectRatio: 1 / 1.56),
              delegate: SliverChildBuilderDelegate(
                  (context, i) => Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ProductCard(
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
                          height: 200,
                          product: homeProvider.product[i],
                        ),
                      ),
                  childCount: homeProvider.product.length),
            )
          ],
        ));
  }
}
