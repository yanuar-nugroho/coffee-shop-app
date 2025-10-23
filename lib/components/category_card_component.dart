import 'package:flutter/material.dart';

class CategoryCardComponent extends StatelessWidget {
  Widget icon;
  CategoryCardComponent({this.icon});
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      width: 70,
      decoration: BoxDecoration(
          color: Colors.blue, borderRadius: BorderRadius.circular(5)),
      child: Center(
        child: icon,
      ),
    );
  }
}
