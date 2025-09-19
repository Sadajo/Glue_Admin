import 'package:flutter/material.dart';

class CommonColor {
  static Color main1 = const Color(0xff1CBFDC);

  static Color gray2 = const Color(0xffF3F4F6);
  static Color gray3 = const Color(0xffD2D5DB);

  static Color charcoal1 = const Color(0xff384050);
}

class CommonStyle {
  static TextStyle white18500 = const TextStyle(
      fontSize: 18, fontWeight: FontWeight.w500, color: Colors.white);

  static TextStyle gray16500 = const TextStyle(
      fontSize: 16, fontWeight: FontWeight.w500, color: Color(0xff9DA2AF));

  static TextStyle charcoal18500 = TextStyle(
      fontSize: 18, fontWeight: FontWeight.w500, color: CommonColor.charcoal1);
}

class CommonFunction {}
