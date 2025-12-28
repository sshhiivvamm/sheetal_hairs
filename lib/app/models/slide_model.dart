import 'package:flutter/material.dart';

import 'e_service_model.dart';
import 'media_model.dart';
import 'parents/model.dart';
import 'salon_model.dart';

class Slide extends Model {
  int order = 0;
  String text = '';
  String button = '';
  String textPosition = '';
  Color textColor = Colors.black;
  Color buttonColor = Colors.blue;
  Color backgroundColor = Colors.white;
  Color indicatorColor = Colors.grey;
  Media image = Media();
  String imageFit = '';
  EService eService = EService();
  Salon salon = Salon();
  bool enabled = false;

  Slide({
    int? order,
    String? text,
    String? button,
    String? textPosition,
    Color? textColor,
    Color? buttonColor,
    Color? backgroundColor,
    Color? indicatorColor,
    Media? image,
    String? imageFit,
    EService? eService,
    Salon? salon,
    bool? enabled,
  }) {
    this.order = order ?? 0;
    this.text = text ?? '';
    this.button = button ?? '';
    this.textPosition = textPosition ?? '';
    this.textColor = textColor ?? Colors.black;
    this.buttonColor = buttonColor ?? Colors.blue;
    this.backgroundColor = backgroundColor ?? Colors.white;
    this.indicatorColor = indicatorColor ?? Colors.grey;
    this.image = image ?? Media();
    this.imageFit = imageFit ?? '';
    this.eService = eService ?? EService();
    this.salon = salon ?? Salon();
    this.enabled = enabled ?? false;
  }

  Slide.fromJson(Map<String, dynamic> json) {
    super.fromJson(json);
    order = intFromJson(json, 'order');
    text = transStringFromJson(json, 'text');
    button = transStringFromJson(json, 'button');
    textPosition = stringFromJson(json, 'text_position');
    textColor = colorFromJson(json, 'text_color');
    buttonColor = colorFromJson(json, 'button_color');
    backgroundColor = colorFromJson(json, 'background_color');
    indicatorColor = colorFromJson(json, 'indicator_color');
    image = mediaFromJson(json, 'image');
    imageFit = stringFromJson(json, 'image_fit');
    eService = json['e_service_id'] != null ? EService(id: json['e_service_id'].toString()) : EService();
    salon = json['salon_id'] != null ? Salon(id: json['salon_id'].toString()) : Salon();
    enabled = boolFromJson(json, 'enabled');
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = this.id;
    data['text'] = this.text;
    return data;
  }
}
