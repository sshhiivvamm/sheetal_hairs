/*
 * File name: salon_model.dart
 * Last modified: 2022.02.16 at 22:12:52
 * Author: SmarterVision - https://codecanyon.net/user/smartervision
 * Copyright (c) 2022
 */

import 'dart:core';

import 'address_model.dart';
import 'availability_hour_model.dart';
import 'media_model.dart';
import 'parents/model.dart';
import 'review_model.dart';
import 'salon_level_model.dart';
import 'tax_model.dart';
import 'user_model.dart';

class Salon extends Model {
  String id = '';
  String name = '';
  String description = '';
  List<Media> images = [];
  String phoneNumber = '';
  String mobileNumber = '';
  SalonLevel salonLevel = SalonLevel();
  List<AvailabilityHour> availabilityHours = [];
  double availabilityRange = 0.0;
  double distance = 0.0;
  bool closed = false;
  bool featured = false;
  Address address = Address();
  List<Tax> taxes = [];

  List<User> employees = [];
  double rate = 0.0;
  List<Review> reviews = [];
  int totalReviews = 0;
  bool verified = false;

  Salon({
    String? id,
    String? name,
    String? description,
    List<Media>? images,
    String? phoneNumber,
    String? mobileNumber,
    SalonLevel? salonLevel,
    List<AvailabilityHour>? availabilityHours,
    double? availabilityRange,
    double? distance,
    bool? closed,
    bool? featured,
    Address? address,
    List<User>? employees,
    double? rate,
    List<Review>? reviews,
    int? totalReviews,
    bool? verified,
  }) {
    this.id = id ?? '';
    this.name = name ?? '';
    this.description = description ?? '';
    this.images = images ?? [];
    this.phoneNumber = phoneNumber ?? '';
    this.mobileNumber = mobileNumber ?? '';
    this.salonLevel = salonLevel ?? SalonLevel();
    this.availabilityHours = availabilityHours ?? [];
    this.availabilityRange = availabilityRange ?? 0.0;
    this.distance = distance ?? 0.0;
    this.closed = closed ?? false;
    this.featured = featured ?? false;
    this.address = address ?? Address();
    this.employees = employees ?? [];
    this.rate = rate ?? 0.0;
    this.reviews = reviews ?? [];
    this.totalReviews = totalReviews ?? 0;
    this.verified = verified ?? false;
  }

  Salon.fromJson(Map<String, dynamic> json) {
    try {
      super.fromJson(json);
      name = transStringFromJson(json, 'name');
      description = transStringFromJson(json, 'description', defaultValue: "");
      images = mediaListFromJson(json, 'images');
      phoneNumber = stringFromJson(json, 'phone_number');
      mobileNumber = stringFromJson(json, 'mobile_number');
      salonLevel = objectFromJson(
        json,
        'salon_level',
        (v) => SalonLevel.fromJson(v),
      );
      availabilityHours = listFromJson(
        json,
        'availability_hours',
        (v) => AvailabilityHour.fromJson(v),
      );
      availabilityRange = doubleFromJson(json, 'availability_range');
      distance = doubleFromJson(json, 'distance');
      closed = boolFromJson(json, 'closed');
      featured = boolFromJson(json, 'featured');
      address = objectFromJson(json, 'address', (v) => Address.fromJson(v));
      taxes = listFromJson(json, 'taxes', (v) => Tax.fromJson(v));
      employees = listFromJson(json, 'users', (v) => User.fromJson(v));
      rate = doubleFromJson(json, 'rate');
      reviews = listFromJson(json, 'salon_reviews', (v) => Review.fromJson(v));
      totalReviews = reviews.isEmpty
          ? intFromJson(json, 'total_reviews')
          : reviews.length;
      verified = boolFromJson(json, 'verified');
    } catch (e) {
      // If parsing fails, set default values
      print('Error parsing Salon from JSON: $e');
      name = 'Unknown Salon';
      description = '';
      images = [];
      phoneNumber = '';
      mobileNumber = '';
      salonLevel = SalonLevel();
      availabilityHours = [];
      availabilityRange = 0.0;
      distance = 0.0;
      closed = false;
      featured = false;
      address = Address();
      taxes = [];
      employees = [];
      rate = 0.0;
      reviews = [];
      totalReviews = 0;
      verified = false;
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['description'] = this.description;
    data['closed'] = this.closed;
    data['phone_number'] = this.phoneNumber;
    data['mobile_number'] = this.mobileNumber;
    data['rate'] = this.rate;
    data['total_reviews'] = this.totalReviews;
    data['verified'] = this.verified;
    data['distance'] = this.distance;
    return data;
  }

  String get firstImageUrl =>
      this.images.isNotEmpty ? this.images.first.url : '';

  String get firstImageThumb =>
      this.images.isNotEmpty ? this.images.first.thumb : '';

  String get firstImageIcon =>
      this.images.isNotEmpty ? this.images.first.icon : '';

  @override
  bool get hasData {
    return id.isNotEmpty && name.isNotEmpty;
  }

  Map<String, List<String>> groupedAvailabilityHours() {
    Map<String, List<String>> result = {};
    this.availabilityHours.forEach((element) {
      if (result.containsKey(element.day)) {
        result[element.day]?.add(element.startAt + ' - ' + element.endAt);
      } else {
        result[element.day] = [element.startAt + ' - ' + element.endAt];
      }
    });
    return result;
  }

  List<String> getAvailabilityHoursData(String day) {
    List<String> result = [];
    this.availabilityHours.forEach((element) {
      if (element.day == day) {
        result.add(element.data);
      }
    });
    return result;
  }

  @override
  bool operator ==(dynamic other) =>
      identical(this, other) ||
      super == other &&
          other is Salon &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          description == other.description &&
          images == other.images &&
          phoneNumber == other.phoneNumber &&
          mobileNumber == other.mobileNumber &&
          salonLevel == other.salonLevel &&
          availabilityRange == other.availabilityRange &&
          distance == other.distance &&
          closed == other.closed &&
          featured == other.featured &&
          address == other.address &&
          rate == other.rate &&
          reviews == other.reviews &&
          totalReviews == other.totalReviews &&
          verified == other.verified;

  @override
  int get hashCode =>
      super.hashCode ^
      id.hashCode ^
      name.hashCode ^
      description.hashCode ^
      images.hashCode ^
      phoneNumber.hashCode ^
      mobileNumber.hashCode ^
      salonLevel.hashCode ^
      availabilityRange.hashCode ^
      distance.hashCode ^
      closed.hashCode ^
      featured.hashCode ^
      address.hashCode ^
      rate.hashCode ^
      reviews.hashCode ^
      totalReviews.hashCode ^
      verified.hashCode;
}
