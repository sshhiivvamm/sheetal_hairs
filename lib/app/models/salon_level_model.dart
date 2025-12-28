/*
 * Copyright (c) 2020 .
 */

import 'dart:core';

import 'parents/model.dart';

class SalonLevel extends Model {
  String id = '';
  String name = '';
  double commission = 0.0;

  SalonLevel({String? id, String? name, double? commission}) {
    this.id = id ?? '';
    this.name = name ?? '';
    this.commission = commission ?? 0.0;
  }

  SalonLevel.fromJson(Map<String, dynamic> json) {
    super.fromJson(json);
    name = transStringFromJson(json, 'name');
    commission = doubleFromJson(json, 'commission');
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['commission'] = this.commission;
    return data;
  }
}
