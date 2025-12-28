/*
 * File name: option_model.dart
 * Last modified: 2022.02.07 at 16:19:40
 * Author: SmarterVision - https://codecanyon.net/user/smartervision
 * Copyright (c) 2022
 */

import 'media_model.dart';
import 'parents/model.dart';

class Option extends Model {
  String id = '';
  String optionGroupId = '';
  String eServiceId = '';
  String name = '';
  double price = 0.0;
  Media image = Media();
  String description = '';

  Option({String? id, String? optionGroupId, String? eServiceId, String? name, double? price, Media? image, String? description}) {
    this.id = id ?? '';
    this.optionGroupId = optionGroupId ?? '';
    this.eServiceId = eServiceId ?? '';
    this.name = name ?? '';
    this.price = price ?? 0.0;
    this.image = image ?? Media();
    this.description = description ?? '';
  }

  Option.fromJson(Map<String, dynamic> json) {
    super.fromJson(json);
    optionGroupId = stringFromJson(json, 'option_group_id', defaultValue: '0');
    eServiceId = stringFromJson(json, 'e_service_id', defaultValue: '0');
    name = transStringFromJson(json, 'name');
    price = doubleFromJson(json, 'price');
    description = transStringFromJson(json, 'description');
    image = mediaFromJson(json, 'image');
  }

  Map<String, dynamic> toJson() {
    var map = new Map<String, dynamic>();
    if (id.isNotEmpty) map["id"] = id;
    if (name.isNotEmpty) map["name"] = name;
    if (price > 0) map["price"] = price;
    if (description.isNotEmpty) map["description"] = description;
    if (optionGroupId.isNotEmpty) map["option_group_id"] = optionGroupId;
    if (eServiceId.isNotEmpty) map["e_service_id"] = eServiceId;
    if (this.image.id.isNotEmpty) {
      map['image'] = this.image.toJson();
    }
    return map;
  }

  @override
  bool operator ==(dynamic other) =>
      identical(this, other) ||
      super == other &&
          other is Option &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          optionGroupId == other.optionGroupId &&
          eServiceId == other.eServiceId &&
          name == other.name &&
          price == other.price &&
          image == other.image &&
          description == other.description;

  @override
  int get hashCode => super.hashCode ^ id.hashCode ^ optionGroupId.hashCode ^ eServiceId.hashCode ^ name.hashCode ^ price.hashCode ^ image.hashCode ^ description.hashCode;
}
