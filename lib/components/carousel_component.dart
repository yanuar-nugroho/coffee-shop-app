import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class CarouselComponent extends StatelessWidget {
  List categoryItems = [];
  CarouselComponent({this.categoryItems});
  @override
  Widget build(BuildContext context) {
    return Container(
      child: CarouselSlider(
          items: List.generate(
              categoryItems.length,
              (index) => Container(
                    height: 150,
                    width: double.infinity,
                    child: Image.network(
                      categoryItems[index],
                      fit: BoxFit.cover,
                    ),
                  )),
          options: CarouselOptions(
            initialPage: 0,
            autoPlay: true,
            height: 150,
            enableInfiniteScroll: true,
          )),
    );
  }
}
