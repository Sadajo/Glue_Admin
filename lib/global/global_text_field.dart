import '../common/common.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

///글로벌 텍스트필드 위젯
class GlobalTextField extends StatelessWidget {
  GlobalTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.onChanged,
    this.obscureText = false,
    this.textInputAction = TextInputAction.next,
    this.isNumber = false,
    this.phoneNumber = false,
    this.birthDate = false,
    this.certifyNumber = false,
    this.maxLines = 1,
    this.expanded = false,
    this.onTap,
    this.width,
    this.height,
    this.readOnly = false,
    this.suffixIcon,
    this.prefixIcon,
    this.inputFormatters,
    this.style,
    this.hintStyle,
    this.focusNode,
    this.borderColor,
    this.fillColor,
    this.contentPadding,
  });

  ///컨트롤러 연결
  final TextEditingController controller;

  ///힌트문자
  final String hintText;

  ///키보드 타입 숫자로 할지 여부
  final bool isNumber;

  final bool readOnly;

  ///비밀번호 입력받을지 여부
  final bool obscureText;

  final bool phoneNumber;

  final bool birthDate;

  final bool certifyNumber;

  final List<TextInputFormatter>? inputFormatters;

  ///텍스트필드에 입력할때마다 할 펑션
  final Function? onChanged;

  final Function? onTap;

  ///키보드 완료버튼 타입
  final TextInputAction textInputAction;

  final int maxLines;

  final bool expanded;

  final FocusNode? focusNode;

  final double? width;

  final double? height;

  final Widget? prefixIcon;

  final Widget? suffixIcon;

  final TextStyle? style;

  final TextStyle? hintStyle;

  final Color? borderColor;

  final Color? fillColor;

  final EdgeInsetsGeometry? contentPadding;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        width: expanded
            ? null
            : width != null
                ? width!
                : MediaQuery.of(context).size.width,
        height: height,
        child: TextField(
          readOnly: readOnly,
          focusNode: focusNode,
          obscureText: obscureText ? true : false,
          textInputAction: textInputAction,

          //비밀번호 입력시 ⦁로 표시
          obscuringCharacter: "⦁",
          //텍스트필드에 입력할때마다 할 펑션
          onChanged: (value) {
            onChanged != null ? onChanged!() : null;
          },
          onTap: () {
            if (onTap != null) {
              onTap!();
            }
          },
          inputFormatters: isNumber
              ? [FilteringTextInputFormatter.digitsOnly]
              : inputFormatters ?? [],
          textAlign: TextAlign.start,
          maxLines: maxLines,
          controller: controller,
          style: style ?? CommonStyle.gray16500,
          keyboardType:
              isNumber ? TextInputType.number : TextInputType.emailAddress,
          decoration: InputDecoration(
              prefixIconConstraints:
                  BoxConstraints(maxHeight: 19 + 12, minHeight: 19),
              prefixIcon: Padding(
                padding: EdgeInsets.only(left: 16, right: 8),
                child: prefixIcon,
              ),
              suffixIconConstraints:
                  BoxConstraints(maxHeight: 19 + 12, minHeight: 19),
              suffixIcon: Padding(
                padding: EdgeInsets.only(right: 16),
                child: suffixIcon,
              ),
              // 힌트문자
              hintText: hintText,
              hintStyle: hintStyle ?? CommonStyle.gray16500,
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: borderColor ?? CommonColor.gray3),
                borderRadius: BorderRadius.circular(0),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: CommonColor.gray3),
                borderRadius: BorderRadius.circular(0),
              ),
              contentPadding: contentPadding ??
                  EdgeInsets.symmetric(vertical: 20, horizontal: 16),
              filled: true,
              fillColor: fillColor ?? Colors.white),
        ));
  }
}
