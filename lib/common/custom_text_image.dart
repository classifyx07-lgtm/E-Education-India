import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../styles/design.dart';


class CustomTextImage extends StatelessWidget {
  @required
  String text;
  String icons;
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
  TextDecoration? linethrough;
  final Color? iconColor;

  CustomTextImage(
      {super.key,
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
      required this.icons,
      this.linethrough,
      this.iconColor,
      });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(
          DesignConfig.setSvgPath(icons),
          width: 15,
          color: iconColor,
        ),
        DesignConfig.space(w: 5),
        Text(
          style: GoogleFonts.raleway(
            letterSpacing: letterspace,
            foreground: foreground,
            fontSize: fontSize,
            color: color,
            fontWeight: fontWeight,
            decoration: linethrough,
          ),
          text,
          maxLines: maxLine,
          textAlign: align,
        ),
      ],
    );
  }
}
