import 'package:flutter/material.dart';
import '../common/common.dart';

class GlobalButton extends StatelessWidget {
  const GlobalButton(
      {super.key,
      required this.buttonText,
      required this.onTap,
      this.buttonColor,
      this.borderColor,
      this.borderRadius,
      this.textStyle,
      this.width,
      this.padding,
      this.suffix,
      this.mainAxisAlignment});

  final String buttonText;
  final Function onTap;
  final Color? buttonColor;
  final Color? borderColor;
  final double? width;
  final TextStyle? textStyle;
  final Widget? suffix;
  final EdgeInsets? padding;
  final BorderRadius? borderRadius;
  final MainAxisAlignment? mainAxisAlignment;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onTap();
      },
      child: Container(
        width: width ?? MediaQuery.of(context).size.width,
        padding: padding ?? EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        decoration: BoxDecoration(
          color: buttonColor ?? CommonColor.main1,
          borderRadius: borderRadius ?? BorderRadius.circular(8),
          border: borderColor != null ? Border.all(color: borderColor!) : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: mainAxisAlignment ?? MainAxisAlignment.center,
          children: [
            Text(buttonText,
                style: textStyle ?? CommonStyle.white18500,
                textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
