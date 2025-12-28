/*
 * File name: coupon_model.dart
 * Last modified: 2022.02.12 at 00:59:13
 * Author: SmarterVision - https://codecanyon.net/user/smartervision
 * Copyright (c) 2022
 */

import 'parents/model.dart';

// class Coupon extends Model {
//   String id = '';
//   String code = '';
//   double discount = 0.0;
//   String discountType = '';
//   double value = 0.0;

//   Coupon({String? id, String? code, double? discount, String? discountType, double? value}) {
//     this.id = id ?? '';
//     this.code = code ?? '';
//     this.discount = discount ?? 0.0;
//     this.discountType = discountType ?? '';
//     this.value = value ?? 0.0;
//   }

//   Coupon.fromJson(Map<String, dynamic> json) {
//     super.fromJson(json);
//     code = stringFromJson(json, 'code');
//     discount = doubleFromJson(json, 'discount');
//     discountType = stringFromJson(json, 'discount_type');
//     value = doubleFromJson(json, 'value');
//   }

//   @override
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = Map<String, dynamic>();
//     data['id'] = this.id;
//     data['code'] = this.code;
//     data['discount'] = this.discount;
//     data['discount_type'] = this.discountType;
//     data['value'] = this.value;
//     return data;
//   }
// }

// import '../models/model.dart'; // 👈 keep if you’re extending a base Model
// import '../helpers/custom_parser.dart'; // 👈 your helper functions (stringFromJson, etc.)

//
class Coupon {
  int? id;
  String? code;
  double? discount;
  String? discountType;
  String? description;
  DateTime? expiresAt;
  bool? enabled;
  double? value;

  Coupon({
    this.id,
    this.code,
    this.discount,
    this.discountType,
    this.description,
    this.expiresAt,
    this.enabled,
    this.value,
  });

  bool get hasData => id != null && code != null;

  factory Coupon.fromJson(Map<String, dynamic> json) {
    return Coupon(
      id: json['id'],
      code: json['code'],
      discount: (json['discount'] ?? 0).toDouble(),
      discountType: json['discount_type'],
      description: json['description']?['en'] ?? '',
      expiresAt: json['expires_at'] != null
          ? DateTime.parse(json['expires_at'])
          : null,
      enabled: json['enabled'] ?? false,
      value: (json['value'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'code': code,
      'discount': discount,
      'discount_type': discountType,
      'description': description,
      'expires_at': expiresAt?.toIso8601String(),
      'enabled': enabled,
      'value': value,
    };
  }
}
