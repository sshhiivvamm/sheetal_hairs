/*
 * File name: review_model.dart
 * Last modified: 2022.02.10 at 17:46:03
 * Author: SmarterVision - https://codecanyon.net/user/smartervision
 * Copyright (c) 2022
 */
import 'booking_model.dart';
import 'parents/model.dart';

class Review extends Model {
  String id = '';
  double rate = 0.0;
  String review = '';
  DateTime createdAt = DateTime.now();
  Booking booking = Booking();

  Review({String? id, double? rate, String? review, DateTime? createdAt}) {
    this.id = id ?? '';
    this.rate = rate ?? 0.0;
    this.review = review ?? '';
    this.createdAt = createdAt ?? DateTime.now();
  }

  Review.fromJson(Map<String, dynamic> json) {
    super.fromJson(json);
    rate = doubleFromJson(json, 'rate');
    review = stringFromJson(json, 'review');
    createdAt = dateFromJson(json, 'created_at', defaultValue: DateTime.now().toLocal());
    booking = objectFromJson(json, 'booking', (v) => Booking.fromJson(v));
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = this.id;
    data['rate'] = this.rate;
    data['review'] = this.review;
    if (booking.id.isNotEmpty) {
      data['booking_id'] = booking.id;
    }
    return data;
  }

  @override
  bool operator ==(dynamic other) =>
      identical(this, other) ||
      super == other &&
          other is Review &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          rate == other.rate &&
          review == other.review &&
          createdAt == other.createdAt &&
          booking == other.booking;

  @override
  int get hashCode => super.hashCode ^ id.hashCode ^ rate.hashCode ^ review.hashCode ^ createdAt.hashCode ^ booking.hashCode;
}
