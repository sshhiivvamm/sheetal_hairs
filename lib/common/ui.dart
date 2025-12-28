/*
 * File name: ui.dart
 * Last modified: 2022.03.12 at 01:51:41
 * Author: SmarterVision - https://codecanyon.net/user/smartervision
 * Copyright (c) 2022
 */

import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart' hide OnTap;
import 'package:get/get.dart';

import '../app/services/settings_service.dart';

class Ui {
  static GetSnackBar SuccessSnackBar({
    String title = 'Success',
    String? message,
    SnackPosition snackPosition = SnackPosition.BOTTOM,
  }) {
    Get.log("[$title] $message");
    return GetSnackBar(
      titleText: Text(
        title.tr,
        style:
            Get.textTheme.titleLarge?.merge(
              TextStyle(color: Get.theme.primaryColor),
            ) ??
            TextStyle(color: Get.theme.primaryColor),
      ),
      messageText: Text(
        message ?? "",
        style:
            Get.textTheme.labelSmall?.merge(
              TextStyle(color: Get.theme.primaryColor),
            ) ??
            TextStyle(color: Get.theme.primaryColor),
      ),
      snackPosition: snackPosition,
      margin: EdgeInsets.all(20),
      backgroundColor: Colors.green,
      icon: Icon(
        Icons.check_circle_outline,
        size: 32,
        color: Get.theme.primaryColor,
      ),
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      borderRadius: 8,
      dismissDirection: DismissDirection.horizontal,
      duration: Duration(seconds: 5),
    );
  }

  static GetSnackBar ErrorSnackBar({
    String title = 'Error',
    String? message,
    SnackPosition snackPosition = SnackPosition.BOTTOM,
  }) {
    Get.log("[$title] $message", isError: true);
    return GetSnackBar(
      titleText: Text(
        title.tr,
        style:
            Get.textTheme.titleLarge?.merge(
              TextStyle(color: Get.theme.primaryColor),
            ) ??
            TextStyle(color: Get.theme.primaryColor),
      ),
      messageText: Text(
        message?.substring(0, min(message.length ?? 0, 200)) ?? "",
        style:
            Get.textTheme.labelSmall?.merge(
              TextStyle(color: Get.theme.primaryColor),
            ) ??
            TextStyle(color: Get.theme.primaryColor),
      ),
      snackPosition: snackPosition,
      margin: EdgeInsets.all(20),
      backgroundColor: Colors.redAccent,
      icon: Icon(
        Icons.remove_circle_outline,
        size: 32,
        color: Get.theme.primaryColor,
      ),
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      borderRadius: 8,
      duration: Duration(seconds: 5),
    );
  }

  static GetSnackBar defaultSnackBar({
    String title = 'Alert',
    String? message,
  }) {
    Get.log("[$title] $message", isError: false);
    return GetSnackBar(
      titleText: Text(
        title.tr,
        style:
            Get.textTheme.titleLarge?.merge(
              TextStyle(color: Get.theme.hintColor),
            ) ??
            TextStyle(color: Get.theme.hintColor),
      ),
      messageText: Text(
        message ?? "",
        style:
            Get.textTheme.labelSmall?.merge(
              TextStyle(color: Get.theme.focusColor),
            ) ??
            TextStyle(color: Get.theme.focusColor),
      ),
      snackPosition: SnackPosition.BOTTOM,
      margin: EdgeInsets.all(20),
      backgroundColor: Get.theme.primaryColor,
      borderColor: Get.theme.focusColor.withOpacity(0.1),
      icon: Icon(
        Icons.warning_amber_rounded,
        size: 32,
        color: Get.theme.hintColor,
      ),
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      borderRadius: 8,
      duration: Duration(seconds: 5),
    );
  }

  static GetSnackBar notificationSnackBar({
    String title = 'Notification',
    required String message,
    required OnTap onTap,
    Widget? mainButton,
  }) {
    Get.log("[$title] $message", isError: false);
    return GetSnackBar(
      onTap: onTap,
      mainButton: mainButton,
      titleText: Text(
        title.tr,
        style:
            Get.textTheme.titleLarge?.merge(
              TextStyle(color: Get.theme.hintColor),
            ) ??
            TextStyle(color: Get.theme.hintColor),
      ),
      messageText: Text(
        message,
        style:
            Get.textTheme.labelSmall?.merge(
              TextStyle(color: Get.theme.focusColor),
            ) ??
            TextStyle(color: Get.theme.focusColor),
      ),
      snackPosition: SnackPosition.TOP,
      margin: EdgeInsets.all(20),
      backgroundColor: Get.theme.primaryColor,
      borderColor: Get.theme.focusColor.withOpacity(0.1),
      icon: Icon(
        Icons.notifications_none,
        size: 32,
        color: Get.theme.hintColor,
      ),
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      borderRadius: 8,
      duration: Duration(seconds: 5),
    );
  }

  static Color parseColor(String hexCode, {double? opacity}) {
    try {
      return Color(
        int.parse(hexCode.replaceAll("#", "0xFF")),
      ).withOpacity(opacity ?? 1);
    } catch (e) {
      return Color(0xFFCCCCCC).withOpacity(opacity ?? 1);
    }
  }

  static void safeBack() {
    try {
      // Close any open snackbars before going back
      if (Get.isSnackbarOpen) {
        Get.closeCurrentSnackbar();
      }
      Get.back();
    } catch (e) {
      // If there's an error, try to go back anyway
      try {
        Get.back();
      } catch (e2) {
        // If that also fails, go to root
        Get.offAllNamed('/');
      }
    }
  }

  static List<Icon> getStarsList(double rate, {double size = 18}) {
    var list = <Icon>[];
    list = List.generate(rate.floor(), (index) {
      return Icon(Icons.star, size: size, color: Color(0xFFFFB24D));
    });
    if (rate - rate.floor() > 0) {
      list.add(Icon(Icons.star_half, size: size, color: Color(0xFFFFB24D)));
    }
    list.addAll(
      List.generate(5 - rate.floor() - (rate - rate.floor()).ceil(), (index) {
        return Icon(Icons.star_border, size: size, color: Color(0xFFFFB24D));
      }),
    );
    return list;
  }

  static Widget getPrice(
    double myPrice, {
    TextStyle? style,
    String zeroPlaceholder = '-',
    String? unit,
  }) {
    var _setting = Get.find<SettingsService>();
    if (style != null) {
      style = style.merge(TextStyle(fontSize: (style.fontSize ?? 14) + 2));
    }
    try {
      if (myPrice == 0) {
        return Text(
          '-',
          style: style ?? Get.textTheme.titleSmall ?? TextStyle(),
        );
      }
      return RichText(
        softWrap: false,
        overflow: TextOverflow.fade,
        maxLines: 1,
        text: _setting.setting.value.currencyRight == false
            ? TextSpan(
                text: _setting.setting.value.defaultCurrency ?? '',
                style: getPriceStyle(
                  style ?? Get.textTheme.titleSmall ?? TextStyle(),
                ),
                children: <TextSpan>[
                  TextSpan(
                    text: myPrice.toStringAsFixed(
                      _setting.setting.value.defaultCurrencyDecimalDigits ?? 2,
                    ),
                    style: style ?? Get.textTheme.titleSmall ?? TextStyle(),
                  ),
                  if (unit != null)
                    TextSpan(
                      text: " " + unit + " ",
                      style: getPriceStyle(
                        style ?? Get.textTheme.titleSmall ?? TextStyle(),
                      ),
                    ),
                ],
              )
            : TextSpan(
                text: myPrice.toStringAsFixed(
                  _setting.setting.value.defaultCurrencyDecimalDigits ?? 2,
                ),
                style: style ?? Get.textTheme.titleSmall ?? TextStyle(),
                children: <TextSpan>[
                  TextSpan(
                    text: _setting.setting.value.defaultCurrency ?? '',
                    style: getPriceStyle(
                      style ?? Get.textTheme.titleSmall ?? TextStyle(),
                    ),
                  ),
                  if (unit != null)
                    TextSpan(
                      text: " " + unit + " ",
                      style: getPriceStyle(
                        style ?? Get.textTheme.titleSmall ?? TextStyle(),
                      ),
                    ),
                ],
              ),
      );
    } catch (e) {
      return Text('');
    }
  }

  static TextStyle getPriceStyle(TextStyle style) {
    return style.merge(
      TextStyle(
        fontWeight: FontWeight.w300,
        fontSize: (style.fontSize ?? 14) - 4,
      ),
    );
  }

  static BoxDecoration getBoxDecoration({
    Color? color,
    double? radius,
    Border? border,
    Gradient? gradient,
  }) {
    return BoxDecoration(
      color: color ?? Get.theme.primaryColor,
      borderRadius: BorderRadius.all(Radius.circular(radius ?? 10)),
      boxShadow: [
        BoxShadow(
          color: Get.theme.focusColor.withOpacity(0.1),
          blurRadius: 10,
          offset: Offset(0, 5),
        ),
      ],
      border:
          border ?? Border.all(color: Get.theme.focusColor.withOpacity(0.05)),
      gradient: gradient,
    );
  }

  static InputDecoration getInputDecoration({
    String hintText = '',
    String? errorText,
    IconData? iconData,
    Widget? suffixIcon,
    Widget? suffix,
  }) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: Get.textTheme.labelSmall ?? TextStyle(),
      prefixIcon: iconData != null
          ? Icon(iconData, color: Get.theme.focusColor).marginOnly(right: 14)
          : SizedBox(),
      prefixIconConstraints: iconData != null
          ? BoxConstraints.expand(width: 38, height: 38)
          : BoxConstraints.expand(width: 0, height: 0),
      floatingLabelBehavior: FloatingLabelBehavior.never,
      contentPadding: EdgeInsets.all(0),
      border: OutlineInputBorder(borderSide: BorderSide.none),
      focusedBorder: OutlineInputBorder(borderSide: BorderSide.none),
      enabledBorder: OutlineInputBorder(borderSide: BorderSide.none),
      suffixIcon: suffixIcon,
      suffix: suffix,
      errorText: errorText,
      counterText: errorText,
    );
  }

  static Html applyHtml(
    String html, {
    TextStyle? style,
    TextAlign? textAlign,
    Alignment alignment = Alignment.centerLeft,
  }) {
    return Html(
      data: html.replaceAll('\r\n', ''),
      extensions: [
        TagExtension(
          tagsToExtend: {"p"},
          builder: (context) {
            return Text(
              context.innerHtml,
              textAlign: textAlign,
              style:
                  style?.merge(TextStyle(fontSize: 11)) ??
                  Get.textTheme.bodyLarge?.merge(TextStyle(fontSize: 11)) ??
                  TextStyle(fontSize: 11),
            );
          },
        ),
      ],
      style: {
        "*": Style(
          textAlign: textAlign,
          alignment: alignment,
          color: style?.color ?? Get.theme.hintColor,
          fontSize: FontSize(style?.fontSize ?? 16.0),
          display: Display.inlineBlock,
          fontWeight: style?.fontWeight ?? FontWeight.w300,
        ),
        "li": Style(
          textAlign: textAlign,
          lineHeight: LineHeight.normal,
          listStylePosition: ListStylePosition.outside,
          fontSize: FontSize(style?.fontSize ?? 14.0),
          display: Display.block,
        ),
        "h4,h5,h6": Style(
          textAlign: textAlign,
          fontSize: FontSize((style?.fontSize ?? 16.0) + 2),
        ),
        "h1,h2,h3": Style(
          textAlign: textAlign,
          lineHeight: LineHeight.number(2),
          fontSize: FontSize((style?.fontSize ?? 18.0) + 4),
        ),
        "br": Style(height: Height(Get.height)),
      },
    );
  }

  static BoxFit getBoxFit(String boxFit) {
    switch (boxFit) {
      case 'cover':
        return BoxFit.cover;
      case 'fill':
        return BoxFit.fill;
      case 'contain':
        return BoxFit.contain;
      case 'fit_height':
        return BoxFit.fitHeight;
      case 'fit_width':
        return BoxFit.fitWidth;
      case 'none':
        return BoxFit.none;
      case 'scale_down':
        return BoxFit.scaleDown;
      default:
        return BoxFit.cover;
    }
  }

  static Html removeHtml(
    String html, {
    required TextStyle style,
    required TextAlign textAlign,
    Alignment alignment = Alignment.centerLeft,
  }) {
    return Html(
      data: html.replaceAll('\r\n', ''),
      extensions: [
        TagExtension(
          tagsToExtend: {"p"},
          builder: (context) {
            return Text(
              context.innerHtml,
              textAlign: textAlign,
              style: style.merge(TextStyle(fontSize: 11)),
            );
          },
        ),
      ],
      style: {
        "*": Style(
          textAlign: textAlign,
          alignment: alignment,
          color: style.color,
          fontSize: FontSize(style.fontSize ?? 11.0),
          display: Display.inlineBlock,
          fontWeight: style.fontWeight,
        ),
        "br": Style(height: Height(Get.height)),
      },
    );
  }

  static AlignmentDirectional getAlignmentDirectional(
    String alignmentDirectional,
  ) {
    switch (alignmentDirectional) {
      case 'top_start':
        return AlignmentDirectional.topStart;
      case 'top_center':
        return AlignmentDirectional.topCenter;
      case 'top_end':
        return AlignmentDirectional.topEnd;
      case 'center_start':
        return AlignmentDirectional.centerStart;
      case 'center':
        return AlignmentDirectional.topCenter;
      case 'center_end':
        return AlignmentDirectional.centerEnd;
      case 'bottom_start':
        return AlignmentDirectional.bottomStart;
      case 'bottom_center':
        return AlignmentDirectional.bottomCenter;
      case 'bottom_end':
        return AlignmentDirectional.bottomEnd;
      default:
        return AlignmentDirectional.bottomEnd;
    }
  }

  static CrossAxisAlignment getCrossAxisAlignment(String textPosition) {
    switch (textPosition) {
      case 'top_start':
        return CrossAxisAlignment.start;
      case 'top_center':
        return CrossAxisAlignment.center;
      case 'top_end':
        return CrossAxisAlignment.end;
      case 'center_start':
        return CrossAxisAlignment.center;
      case 'center':
        return CrossAxisAlignment.center;
      case 'center_end':
        return CrossAxisAlignment.center;
      case 'bottom_start':
        return CrossAxisAlignment.start;
      case 'bottom_center':
        return CrossAxisAlignment.center;
      case 'bottom_end':
        return CrossAxisAlignment.end;
      default:
        return CrossAxisAlignment.start;
    }
  }

  static String getDistance(double distance) {
    String _unit =
        Get.find<SettingsService>().setting.value.distanceUnit ?? 'km';
    if (_unit == 'km') {
      distance *= 1.60934;
    }
    return distance.toStringAsFixed(2) + " " + _unit.tr;
  }
}
