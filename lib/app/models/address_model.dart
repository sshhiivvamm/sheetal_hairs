/*
 * File name: address_model.dart
 * Last modified: 2022.02.26 at 14:50:11
 * Author: SmarterVision - https://codecanyon.net/user/smartervision
 * Copyright (c) 2022
 */

import 'dart:math';

import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'parents/model.dart';

class Address extends Model {
  String id = '';
  String description = '';
  String address = '';
  double latitude = 0.0;
  double longitude = 0.0;
  bool isDefault = false;
  String userId = '';

  Address({
    String? id,
    String? description,
    String? address,
    double? latitude,
    double? longitude,
    bool? isDefault,
    String? userId,
  }) {
    this.id = id ?? '';
    this.description = description ?? '';
    this.address = address ?? '';
    this.latitude = latitude ?? 0.0;
    this.longitude = longitude ?? 0.0;
    this.isDefault = isDefault ?? false;
    this.userId = userId ?? '';
  }

  Address.fromJson(Map<String, dynamic> json) {
    super.fromJson(json);
    description = stringFromJson(json, 'description').replaceAll('\n', ' ');
    address = stringFromJson(json, 'address').replaceAll('\n', ' ');
    latitude = doubleFromJson(json, 'latitude', defaultValue: 0.0);
    longitude = doubleFromJson(json, 'longitude', defaultValue: 0.0);
    isDefault = boolFromJson(json, 'default');
    userId = stringFromJson(json, 'user_id');
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = this.id;
    data['description'] = this.description;
    data['address'] = this.address;
    data['latitude'] = this.latitude;
    data['longitude'] = this.longitude;
    data['default'] = this.isDefault;
    if (this.userId.isNotEmpty) {
      data['user_id'] = this.userId;
    }
    return data;
  }

  bool isUnknown() {
    return latitude == 0.0 || longitude == 0.0;
  }

  String get getDescription {
    if (hasDescription()) return description;
    return address.substring(0, min(address.length, 10));
  }

  bool hasDescription() {
    return description != null && description!.isNotEmpty;
  }

  LatLng getLatLng() {
    if (this.isUnknown()) {
      return LatLng(38.806103, 52.4964453);
    } else {
      return LatLng(this.latitude, this.longitude);
    }
  }
}
