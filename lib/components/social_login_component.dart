import 'package:flutter/material.dart';

class SocialButtonComponent extends StatelessWidget {
  SocialButtonComponent({
    this.icon,
    this.label,
    this.textStyle,
    this.onTap,
    this.backgroundColor,
    this.blurRadius,
    this.borderRadius,
    this.offsetX,
    this.offsetY,
    this.shadowColor,
    this.borderColor,
    this.borderWidth,
    this.gradient,
    this.height,
    this.width,
  });

  final Color backgroundColor;
  final Color shadowColor;
  final Color borderColor;
  final double borderRadius;
  final double blurRadius;
  final double offsetX;
  final double offsetY;
  final double height;
  final double width;
  final double borderWidth;
  final String label;
  final TextStyle textStyle;
  final VoidCallback onTap;
  final Widget icon;
  final List<Color> gradient;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        height: height ?? 60,
        width: width ?? 250,
        decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(borderRadius),
            border: borderColor == null
                ? null
                : Border.all(color: borderColor, width: borderWidth),
            gradient:
                gradient == null ? null : LinearGradient(colors: gradient),
            boxShadow: shadowColor != null
                ? [
                    BoxShadow(
                        blurRadius: blurRadius ?? 6,
                        color: shadowColor,
                        offset: Offset(offsetX ?? 4, offsetY) ?? 0)
                  ]
                : []),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            icon ?? Container(),
            // SizedBox(
            //   width: 10,
            // ),
            Text(
              label ?? "",
              style: textStyle,
            )
          ],
        ),
      ),
    );
  }
}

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
