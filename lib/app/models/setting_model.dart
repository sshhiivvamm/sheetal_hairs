/*
 * File name: setting_model.dart
 * Last modified: 2022.02.10 at 23:28:16
 * Author: SmarterVision - https://codecanyon.net/user/smartervision
 * Copyright (c) 2022
 */

import 'parents/model.dart';

class Setting extends Model {
  String appName = '';
  bool enableStripe = false;
  String defaultTax = '';
  String defaultCurrency = '';
  String fcmKey = '';
  bool enablePaypal = false;
  String defaultTheme = '';
  String mainColor = '';
  String mainDarkColor = '';
  String secondColor = '';
  String secondDarkColor = '';
  String accentColor = '';
  String accentDarkColor = '';
  String scaffoldDarkColor = '';
  String scaffoldColor = '';
  String googleMapsKey = '';
  String mobileLanguage = '';
  String defaultCountryCode = '';
  String appVersion = '';
  bool enableVersion = false;
  bool currencyRight = false;
  int defaultCurrencyDecimalDigits = 2;
  bool enableRazorpay = false;
  String distanceUnit = '';
  String homeSection1 = '';
  String homeSection2 = '';
  String homeSection3 = '';
  String homeSection4 = '';
  String homeSection5 = '';
  String homeSection6 = '';
  String homeSection7 = '';
  String homeSection8 = '';
  String homeSection9 = '';
  String homeSection10 = '';
  String homeSection11 = '';
  String homeSection12 = '';

  Setting({
      String? appName,
      bool? enableStripe,
      String? defaultTax,
      String? defaultCurrency,
      String? fcmKey,
      bool? enablePaypal,
      String? mainColor,
      String? mainDarkColor,
      String? secondColor,
      String? secondDarkColor,
      String? accentColor,
      String? accentDarkColor,
      String? scaffoldDarkColor,
      String? scaffoldColor,
      String? googleMapsKey,
      String? mobileLanguage,
      String? defaultCountryCode,
      String? appVersion,
      bool? enableVersion,
      bool? currencyRight,
      int? defaultCurrencyDecimalDigits,
      bool? enableRazorpay,
      String? distanceUnit,
      String? homeSection1,
      String? homeSection2,
      String? homeSection3,
      String? homeSection4,
      String? homeSection5,
      String? homeSection6,
      String? homeSection7,
      String? homeSection8,
      String? homeSection9,
      String? homeSection10,
      String? homeSection11,
      String? homeSection12}) {
    this.appName = appName ?? '';
    this.enableStripe = enableStripe ?? false;
    this.defaultTax = defaultTax ?? '';
    this.defaultCurrency = defaultCurrency ?? '';
    this.fcmKey = fcmKey ?? '';
    this.enablePaypal = enablePaypal ?? false;
    this.mainColor = mainColor ?? '';
    this.mainDarkColor = mainDarkColor ?? '';
    this.secondColor = secondColor ?? '';
    this.secondDarkColor = secondDarkColor ?? '';
    this.accentColor = accentColor ?? '';
    this.accentDarkColor = accentDarkColor ?? '';
    this.scaffoldDarkColor = scaffoldDarkColor ?? '';
    this.scaffoldColor = scaffoldColor ?? '';
    this.googleMapsKey = googleMapsKey ?? '';
    this.mobileLanguage = mobileLanguage ?? '';
    this.defaultCountryCode = defaultCountryCode ?? '';
    this.appVersion = appVersion ?? '';
    this.enableVersion = enableVersion ?? false;
    this.currencyRight = currencyRight ?? false;
    this.defaultCurrencyDecimalDigits = defaultCurrencyDecimalDigits ?? 2;
    this.enableRazorpay = enableRazorpay ?? false;
    this.distanceUnit = distanceUnit ?? '';
    this.homeSection1 = homeSection1 ?? '';
    this.homeSection2 = homeSection2 ?? '';
    this.homeSection3 = homeSection3 ?? '';
    this.homeSection4 = homeSection4 ?? '';
    this.homeSection5 = homeSection5 ?? '';
    this.homeSection6 = homeSection6 ?? '';
    this.homeSection7 = homeSection7 ?? '';
    this.homeSection8 = homeSection8 ?? '';
    this.homeSection9 = homeSection9 ?? '';
    this.homeSection10 = homeSection10 ?? '';
    this.homeSection11 = homeSection11 ?? '';
    this.homeSection12 = homeSection12 ?? '';
  }

  Setting.fromJson(Map<String, dynamic> json) {
    appName = json['app_name'] ?? '';
    defaultTax = json['default_tax'] ?? 0.0;
    defaultCurrency = json['default_currency'] ?? '';
    fcmKey = json['fcm_key'] ?? '';
    defaultTheme = json['default_theme'] ?? '';
    mainColor = json['main_color'] ?? '';
    mainDarkColor = json['main_dark_color'] ?? '';
    secondColor = json['second_color'] ?? '';
    secondDarkColor = json['second_dark_color'] ?? '';
    accentColor = json['accent_color'] ?? '';
    accentDarkColor = json['accent_dark_color'] ?? '';
    scaffoldDarkColor = json['scaffold_dark_color'] ?? '';
    scaffoldColor = json['scaffold_color'] ?? '';
    googleMapsKey = json['google_maps_key'] ?? '';
    mobileLanguage = json['mobile_language'] ?? '';
    defaultCountryCode = json['default_country_code'] ?? '';
    appVersion = json['app_version'] ?? '';
    distanceUnit = json['distance_unit'] ?? '';
    enableVersion = boolFromJson(json, 'enable_version');
    currencyRight = boolFromJson(json, 'currency_right');
    enableRazorpay = boolFromJson(json, 'enable_razorpay');
    enableStripe = boolFromJson(json, 'enable_stripe');
    enablePaypal = boolFromJson(json, 'enable_paypal');
    defaultCurrencyDecimalDigits = int.tryParse(json['default_currency_decimal_digits'] ?? '2') ?? 2;
    homeSection1 = json['home_section_1'] ?? '';
    homeSection2 = json['home_section_2'] ?? '';
    homeSection3 = json['home_section_3'] ?? '';
    homeSection4 = json['home_section_4'] ?? '';
    homeSection5 = json['home_section_5'] ?? '';
    homeSection6 = json['home_section_6'] ?? '';
    homeSection7 = json['home_section_7'] ?? '';
    homeSection8 = json['home_section_8'] ?? '';
    homeSection9 = json['home_section_9'] ?? '';
    homeSection10 = json['home_section_10'] ?? '';
    homeSection11 = json['home_section_11'] ?? '';
    homeSection12 = json['home_section_12'] ?? '';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['app_name'] = this.appName;
    data['enable_stripe'] = this.enableStripe;
    data['default_tax'] = this.defaultTax;
    data['default_currency'] = this.defaultCurrency;
    data['fcm_key'] = this.fcmKey;
    data['enable_paypal'] = this.enablePaypal;
    data['main_color'] = this.mainColor;
    data['default_theme'] = this.defaultTheme;
    data['main_dark_color'] = this.mainDarkColor;
    data['second_color'] = this.secondColor;
    data['second_dark_color'] = this.secondDarkColor;
    data['accent_color'] = this.accentColor;
    data['accent_dark_color'] = this.accentDarkColor;
    data['scaffold_dark_color'] = this.scaffoldDarkColor;
    data['scaffold_color'] = this.scaffoldColor;
    data['google_maps_key'] = this.googleMapsKey;
    data['mobile_language'] = this.mobileLanguage;
    data['default_country_code'] = this.defaultCountryCode;
    data['app_version'] = this.appVersion;
    data['enable_version'] = this.enableVersion;
    data['currency_right'] = this.currencyRight;
    data['default_currency_decimal_digits'] = this.defaultCurrencyDecimalDigits;
    data['enable_razorpay'] = this.enableRazorpay;
    data['distance_unit'] = this.distanceUnit;
    return data;
  }
}
