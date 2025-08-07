import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomText extends StatelessWidget {
  @required
  String text;
  final double? minFontSize;
  final String? fontFamily;
  final double? fontSize;
  final Color? color;
  final TextAlign? align;
  final FontWeight? fontWeight;
  final double? letterspace;
  final Locale? locale;
  final TextOverflow? overflow;
  final Paint? foreground;
  final int? maxLine;
  final
  TextDecoration? linethrough;
  final Color? lineThroughColor;

  CustomText({super.key,
    this.minFontSize,
    this.overflow,
    this.color,
    this.align,
    this.fontFamily,
    this.letterspace,
    this.fontSize,
    this.fontWeight,
    this.locale,
    this.foreground,
    this.maxLine,
    required this.text,
    this.linethrough,
    this.lineThroughColor});

  @override
  Widget build(BuildContext context) {
    return Text(
      /*style: TextStyle(
        letterSpacing: letterspace,
        foreground: foreground,
        fontSize: fontSize,
        color: color,
        fontWeight: fontWeight,
        decoration: linethrough,
      ),*/
      style: GoogleFonts.poppins(
          letterSpacing: letterspace,
          foreground: foreground,
          fontSize: fontSize,
          color: color,
          fontWeight: fontWeight,
          decoration: linethrough,
          decorationColor:lineThroughColor
      ),
      text,
      maxLines: maxLine,
      textAlign: align,
    );
  }
}
