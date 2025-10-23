import 'package:flutter/material.dart';

class ButtonComponent extends StatelessWidget {
  ButtonComponent(
      {@required this.label,
      this.onTap,
      this.height,
      this.width,
      this.bgColor,
      this.fontColor,
      this.leading,
      this.fontSize,
      this.radius,
      this.fontWeight});

  final String label;
  final VoidCallback onTap;
  final double height, width, fontSize, radius;
  final Color bgColor, fontColor;
  final Widget leading;
  final FontWeight fontWeight;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Container(
        height: height ?? MediaQuery.of(context).size.height * 0.07,
        width: width ?? MediaQuery.of(context).size.width * 0.8,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            leading ?? Container(),
            Text(
              label,
              maxLines: 1,
              style: TextStyle(
                  fontSize: fontSize ?? 18,
                  color: fontColor ?? Colors.black,
                  fontWeight: fontWeight ?? FontWeight.bold),
            ),
            Container()
          ],
        ),
        alignment: Alignment.center,
        decoration: BoxDecoration(
            color: bgColor ?? Theme.of(context).primaryColor,
            borderRadius: BorderRadius.circular(radius ?? 5)),
      ),
      onTap: onTap,
    );
  }
}
