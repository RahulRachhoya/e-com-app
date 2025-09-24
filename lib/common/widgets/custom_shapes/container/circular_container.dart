import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:flutter/cupertino.dart';

class ECircularContainer extends StatelessWidget {
  const ECircularContainer({
    super.key,
    this.height,
    this.width,
    this.radius = ESizes.cardRadiusLg,
    this.padding,
    this.child,
    this.backgroundColor = EColors.white,
    this.borderColor = EColors.lightGrey,
    this.showBorder = false,
    this.margin,
  });

  final double? height;
  final double? width;
  final double radius;
  final EdgeInsetsGeometry? padding;
  final Widget? child;
  final Color backgroundColor;
  final Color borderColor;
  final bool showBorder;
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: padding,
      margin: margin,
      decoration: BoxDecoration(
        border: showBorder ? Border.all(color: borderColor) : null,
        borderRadius: BorderRadius.circular(radius),
        color: backgroundColor,
      ),
      child: child,
    );
  }
}
