import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../styles/design.dart';
import 'app_colors.dart';
import 'custom_text.dart';

class CustomUi {
  /// editbox field
  static Widget editBox(var labelText, var hint,
      TextEditingController controller, TextInputType textInputType) {
    return TextFormField(
      controller: controller,
      keyboardType: textInputType,
      decoration: InputDecoration(
          labelText: labelText,
          labelStyle:
              const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          hintText: hint,
          isDense: true,
          border: OutlineInputBorder(
            borderRadius: DesignConfig.roundRadius(30),
            borderSide: const BorderSide(color: greyColor, width: 1),
          )),
    );
  }


  /// customEditBox
  static Widget customerEditBox(
      var labelText,
      //var hint,
      TextEditingController controller,
      TextInputType textInputType,
      bool? editable,
      TextInputAction? textInputAction) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteColor,
        boxShadow: [
          BoxShadow(
            color: greyColor.withOpacity(0.2),
            offset: Offset(0.0, 1.0), //(x,y)
            blurRadius: 6.0,
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextFormField(
              textAlign: TextAlign.start,
              controller: controller,
              keyboardType: textInputType,
              textInputAction: textInputAction,
              readOnly: editable!,
              decoration: InputDecoration(
                contentPadding: EdgeInsets.only(left: 15),
                border: InputBorder.none,
                isDense: false,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// customEditBox
  static Widget customerEditBox2(
      var labelText,
      //var hint,
      TextEditingController controller,
      TextInputType textInputType,
      bool? editable,
      TextInputAction? textInputAction) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: whiteColor,
          boxShadow: [
            BoxShadow(
              color: greyColor.withOpacity(0.2),
              offset: Offset(0.0, 1.0), //(x,y)
              blurRadius: 6.0,
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: TextFormField(
                textAlign: TextAlign.start,
                controller: controller,
                keyboardType: textInputType,
                textInputAction: textInputAction,
                readOnly: editable!,
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.only(left: 15),
                  border: InputBorder.none,
                  isDense: false,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  ///
  static Widget customerEditBoxImage(
      var labelText,
      //var hint,
      TextEditingController controller,
      TextInputType textInputType,
      String icons,
      bool? editable) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteColor,
        boxShadow: [
          BoxShadow(
            color: greyColor.withOpacity(0.2),
            offset: Offset(0.0, 1.0), //(x,y)
            blurRadius: 6.0,
          ),
        ],
      ),
      child: Row(
        children: [
          Padding(
              padding: const EdgeInsets.only(left: 15),
              child: SvgPicture.asset(DesignConfig.setSvgPath('$icons'))),
          DesignConfig.space(w: 10),
          Expanded(
            child: TextFormField(
              textAlign: TextAlign.start,
              controller: controller,
              keyboardType: textInputType,
              readOnly: editable!,
              decoration: InputDecoration(
                //contentPadding: EdgeInsets.only(left: 15),
                border: InputBorder.none,
                isDense: false,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// customEditBox
  static Widget customPhoneEditBox(
      var labelText,
      //var hint,
      TextEditingController controller,
      TextInputType textInputType,
      String icons,
      bool? editable) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteColor,
        boxShadow: [
          BoxShadow(
            color: greyColor.withOpacity(0.2),
            offset: Offset(0.0, 1.0), //(x,y)
            blurRadius: 6.0,
          ),
        ],
      ),
      child: Row(
        children: [
          Padding(
              padding: const EdgeInsets.only(left: 15),
              child: SvgPicture.asset(DesignConfig.setSvgPath('$icons'))),
          DesignConfig.space(w: 10),
          Expanded(
            child: TextFormField(
              textAlign: TextAlign.start,
              controller: controller,
              keyboardType: textInputType,
              readOnly: editable!,
              maxLines: 1,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(10)
              ],
              decoration: const InputDecoration(
                //contentPadding: EdgeInsets.only(left: 15),
                border: InputBorder.none,
                isDense: false,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// customEditBox with +91
  static Widget customPhoneEditBox91(
      var labelText,
      //var hint,
      TextEditingController controller,
      TextInputType textInputType,
      String icons,
      bool? editable) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteColor,
        boxShadow: [
          BoxShadow(
            color: greyColor.withOpacity(0.2),
            offset: Offset(0.0, 1.0), //(x,y)
            blurRadius: 6.0,
          ),
        ],
      ),
      child: Row(
        children: [
          Padding(
              padding: const EdgeInsets.only(left: 0),
              child: SvgPicture.asset(DesignConfig.setSvgPath('$icons'))),
          DesignConfig.space(w: 10),
          CustomText(
            text: "+91",
            fontWeight: FontWeight.w300,
            fontSize: 16.px,
            color: blackColor,
          ),
          DesignConfig.space(w: 4),
          Expanded(
            child: TextFormField(
              textAlign: TextAlign.start,
              controller: controller,
              keyboardType: textInputType,
              readOnly: editable!,
              maxLines: 1,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(10)
              ],
              decoration: const InputDecoration(
                //contentPadding: EdgeInsets.only(left: 15),
                border: InputBorder.none,
                isDense: false,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// primary button
  static Widget primaryButton(
      String text,
      Function onPressed,
      double border,
      Color backgroundColor,
      Color textColor,
      double fontSize,
      FontWeight fontWeight) {
    return Container(
        height: 45,
        width: double.infinity,
        margin: const EdgeInsets.symmetric(horizontal: 2),
        child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(border),
              ),
              backgroundColor: backgroundColor,
            ),
            onPressed: () {
              onPressed();
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CustomText(
                  text: text,
                  color: textColor,
                  fontWeight: fontWeight,
                  fontSize: fontSize,
                )
              ],
            )));
  }

  static Widget circularButton(final double? width, double? height,
      Color? color, Icon? icon, Function onClick) {
    return Container(
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      width: width,
      height: height,
      child: IconButton(
          icon: icon!,
          enableFeedback: true,
          onPressed: () {
            onClick();
          }),
    );
  }

  static Widget outlinedButton(
      String text,
      Function onPressed,
      double border,
      Color borderColor,
      Color textColor,
      double fontSize,
      FontWeight fontWeight) {
    return Container(
        height: 45,
        width: double.infinity,
        margin: const EdgeInsets.symmetric(horizontal: 7),
        child: OutlinedButton(
          style: OutlinedButton.styleFrom(
              side: BorderSide(color: borderColor),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(border),
              )
              //backgroundColor: backgroundColor,
              ),
          onPressed: () {
            onPressed();
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomText(
                text: text,
                color: textColor,
                fontWeight: fontWeight,
                fontSize: fontSize,
              )
            ],
          ),
        ));
  }
}
