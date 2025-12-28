/*
 * File name: model.dart
 * Last modified: 2022.02.11 at 18:24:30
 * Author: SmarterVision - https://codecanyon.net/user/smartervision
 * Copyright (c) 2022
 */

import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../../../common/ui.dart';
import '../../services/translation_service.dart';
import '../media_model.dart';

abstract class Model {
  String id = '';

  bool get hasData => id.isNotEmpty;

  void fromJson(Map<String, dynamic> json) {
    id = stringFromJson(json, 'id', defaultValue: "0");
  }

  @override
  bool operator ==(dynamic other) {
    return other.id == this.id;
  }

  @override
  int get hashCode => this.id.hashCode;

  Map<String, dynamic> toJson();

  @override
  String toString() {
    return toJson().toString();
  }

  Color colorFromJson(
    Map<String, dynamic> json,
    String attribute, {
    String defaultHexColor = "#000000",
  }) {
    try {
      if (json[attribute] != null &&
          json[attribute] != 'null' &&
          json[attribute] != null) {
        return Ui.parseColor(json[attribute].toString());
      }
      return Ui.parseColor(defaultHexColor);
    } catch (e) {
      // Return default color instead of throwing exception
      return Ui.parseColor(defaultHexColor);
    }
  }

  String stringFromJson(
    Map<String, dynamic> json,
    String attribute, {
    String defaultValue = '',
  }) {
    try {
      if (json[attribute] != null &&
          json[attribute] != 'null' &&
          json[attribute] != null) {
        return json[attribute].toString();
      }
      return defaultValue;
    } catch (e) {
      // Return default value instead of throwing exception
      return defaultValue;
    }
  }

  String transStringFromJson(
    Map<String, dynamic> json,
    String attribute, {
    String defaultValue = '',
    String? defaultLocale,
  }) {
    try {
      if (json[attribute] != null) {
        if (json[attribute] is Map<String, dynamic>) {
          var json2 =
              json[attribute][defaultLocale ?? Get.locale!.languageCode];
          if (json2 == null) {
            var languageCode2 = Get.find<TranslationService>()
                .getLocale()
                .languageCode;
            if (json[attribute][languageCode2] != null &&
                json[attribute][languageCode2] != 'null' &&
                json[attribute][languageCode2] != null)
              return json[attribute][languageCode2].toString();
            else
              return defaultValue;
          } else {
            if (json2 != null && json2 != 'null' && json2 != null)
              return json2.toString();
            else
              return defaultValue;
          }
        } else {
          // Handle null values properly
          if (json[attribute] == null || json[attribute] == 'null') {
            return defaultValue;
          }
          return json[attribute].toString();
        }
      } else {
        return defaultValue;
      }
    } catch (e) {
      // Return default value instead of throwing exception
      return defaultValue;
    }
  }

  DateTime dateFromJson(
    Map<String, dynamic> json,
    String attribute, {
    DateTime? defaultValue,
  }) {
    try {
      if (json[attribute] != null &&
          json[attribute] != 'null' &&
          json[attribute] != null) {
        return DateTime.parse(json[attribute].toString()).toLocal();
      }
      return defaultValue ?? DateTime.now();
    } catch (e) {
      // Return default value instead of throwing exception
      return defaultValue ?? DateTime.now();
    }
  }

  String durationFromJson(
    Map<String, dynamic> json,
    String attribute, {
    String defaultValue = '00:00',
    String fromFormat = 'HH:mm',
    String toFormat = "HH'h' mm'm'",
  }) {
    try {
      String timeString = stringFromJson(
        json,
        attribute,
        defaultValue: defaultValue,
      );
      return DateFormat(
        toFormat,
      ).format(DateFormat(fromFormat).parse(timeString));
    } catch (e) {
      return DateFormat(
        toFormat,
      ).format(DateFormat(fromFormat).parse(defaultValue));
    }
  }

  dynamic mapFromJson(
    Map<String, dynamic> json,
    String attribute, {
    Map<dynamic, dynamic>? defaultValue,
  }) {
    try {
      if (json[attribute] != null &&
          json[attribute] != 'null' &&
          json[attribute] != null) {
        return jsonDecode(json[attribute].toString());
      }
      return defaultValue ?? {};
    } catch (e) {
      // Return default value instead of throwing exception
      return defaultValue ?? {};
    }
  }

  int intFromJson(
    Map<String, dynamic> json,
    String attribute, {
    int defaultValue = 0,
  }) {
    try {
      if (json[attribute] != null &&
          json[attribute] != 'null' &&
          json[attribute] != null) {
        if (json[attribute] is int) {
          return json[attribute];
        }
        return int.parse(json[attribute].toString());
      }
      return defaultValue;
    } catch (e) {
      // Return default value instead of throwing exception
      return defaultValue;
    }
  }

  double doubleFromJson(
    Map<String, dynamic> json,
    String attribute, {
    int decimal = 2,
    double defaultValue = 0.0,
  }) {
    try {
      if (json[attribute] != null &&
          json[attribute] != 'null' &&
          json[attribute] != null) {
        if (json[attribute] is double) {
          return double.parse(json[attribute].toStringAsFixed(decimal));
        }
        if (json[attribute] is int) {
          return double.parse(
            json[attribute].toDouble().toStringAsFixed(decimal),
          );
        }
        var parsed = double.tryParse(json[attribute].toString());
        return parsed != null
            ? double.parse(parsed.toStringAsFixed(decimal))
            : defaultValue;
      }
      return defaultValue;
    } catch (e) {
      // Return default value instead of throwing exception
      return defaultValue;
    }
  }

  bool boolFromJson(
    Map<String, dynamic> json,
    String attribute, {
    bool defaultValue = false,
  }) {
    try {
      if (json[attribute] != null &&
          json[attribute] != 'null' &&
          json[attribute] != null) {
        if (json[attribute] is bool) {
          return json[attribute];
        } else if ((json[attribute] is String) &&
            !['0', '', 'false', 'null'].contains(json[attribute])) {
          return true;
        } else if ((json[attribute] is int) &&
            ![0, -1].contains(json[attribute])) {
          return true;
        }
        return false;
      }
      return defaultValue;
    } catch (e) {
      // Return default value instead of throwing exception
      return defaultValue;
    }
  }

  Media mediaFromJson(Map<String, dynamic> json, String attribute) {
    try {
      Media media = new Media();
      if (json['media'] != null &&
          json['media'] != 'null' &&
          (json['media'] as List).length > 0) {
        media = Media.fromJson(json['media'][0]);
      }
      return media;
    } catch (e) {
      // Return default media instead of throwing exception
      return new Media();
    }
  }

  List<Media> mediaListFromJson(Map<String, dynamic> json, String attribute) {
    try {
      List<Media> medias = [new Media()];
      if (json['media'] != null &&
          json['media'] != 'null' &&
          (json['media'] as List).length > 0) {
        medias = List.from(
          json['media'],
        ).map((element) => Media.fromJson(element)).toSet().toList();
      }
      return medias;
    } catch (e) {
      // Return default media list instead of throwing exception
      return [new Media()];
    }
  }

  List<T> listFromJsonArray<T>(
    Map<String, dynamic> json,
    List<String> attribute,
    T Function(Map<String, dynamic>) callback,
  ) {
    try {
      String? _attribute = attribute.firstWhere(
        (element) => (json[element] != null && json[element] != 'null'),
        orElse: () => '',
      );
      return listFromJson(json, _attribute ?? '', callback);
    } catch (e) {
      // Return empty list instead of throwing exception
      return <T>[];
    }
  }

  List<T> listFromJson<T>(
    Map<String, dynamic> json,
    String attribute,
    T Function(Map<String, dynamic>) callback,
  ) {
    try {
      List<T> _list = <T>[];
      if (json[attribute] != null &&
          json[attribute] != 'null' &&
          json[attribute] is List &&
          json[attribute].length > 0) {
        json[attribute].forEach((v) {
          if (v is Map<String, dynamic>) {
            _list.add(callback(v));
          }
        });
      }
      return _list;
    } catch (e) {
      // Return empty list instead of throwing exception
      return <T>[];
    }
  }

  T objectFromJson<T>(
    Map<String, dynamic> json,
    String attribute,
    T Function(Map<String, dynamic>) callback, {
    T? defaultValue,
  }) {
    try {
      if (json[attribute] != null && json[attribute] != 'null') {
        // Handle case where the attribute is a List instead of Map
        if (json[attribute] is List && json[attribute].isNotEmpty) {
          // If it's a list, take the first item
          var firstItem = json[attribute][0];
          if (firstItem is Map<String, dynamic>) {
            return callback(firstItem);
          }
        } else if (json[attribute] is Map<String, dynamic>) {
          return callback(json[attribute]);
        }
      }
      return defaultValue ?? callback({});
    } catch (e) {
      // Return default value instead of throwing exception
      return defaultValue ?? callback({});
    }
  }
}
