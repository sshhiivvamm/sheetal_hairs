/*
 * File name: booking_model.dart
 * Last modified: 2022.03.11 at 23:34:48
 * Author: SmarterVision - https://codecanyon.net/user/smartervision
 * Copyright (c) 2022
 */

import 'package:get/get.dart';

import 'address_model.dart';
import 'booking_status_model.dart';
import 'coupon_model.dart';
import 'e_service_model.dart';
import 'option_model.dart';
import 'parents/model.dart';
import 'payment_model.dart';
import 'salon_model.dart';
import 'tax_model.dart';
import 'user_model.dart';

class Booking extends Model {
  String id = '';
  String hint = '';
  bool cancel = false;
  bool atSalon = false;
  double duration = 0.0;

  BookingStatus status = BookingStatus();
  User user = User();
  User employee = User();
  Salon salon = Salon();

  var quantity = 0.obs;
  var eServices = <EService>[].obs;
  var options = <Option>[].obs;
  List<Tax> taxes = [];
  Address address = Address();
  Coupon coupon = Coupon();
  DateTime bookingAt = DateTime.now();
  DateTime startAt = DateTime.now();
  DateTime endsAt = DateTime.now();
  Payment payment = Payment();

  Booking({
    String? id,
    String? hint,
    bool? cancel,
    bool? atSalon,
    double? duration,
    int? quantity,
    BookingStatus? status,
    User? user,
    User? employee,
    List<EService>? eServices,
    Salon? salon,
    List<Option>? options,
    List<Tax>? taxes,
    Address? address,
    Coupon? coupon,
    DateTime? bookingAt,
    DateTime? startAt,
    DateTime? endsAt,
    Payment? payment,
  }) {
    this.id = id ?? '';
    this.hint = hint ?? '';
    this.cancel = cancel ?? false;
    this.atSalon = atSalon ?? false;
    this.duration = duration ?? 0.0;
    this.quantity.value = quantity ?? 0;
    this.status = status ?? BookingStatus();
    this.user = user ?? User();
    this.employee = employee ?? User();
    this.eServices.assignAll(eServices ?? []);
    this.salon = salon ?? Salon();

    this.options.assignAll(options ?? []);
    this.taxes = taxes ?? [];
    this.address = address ?? Address();
    this.coupon = coupon ?? Coupon();
    this.bookingAt = bookingAt ?? DateTime.now();
    this.startAt = startAt ?? DateTime.now();
    this.endsAt = endsAt ?? DateTime.now();
    this.payment = payment ?? Payment();
  }

  Booking.fromJson(Map<String, dynamic> json) {
    super.fromJson(json);
    hint = stringFromJson(json, 'hint');
    cancel = boolFromJson(json, 'cancel');
    atSalon = boolFromJson(json, 'at_salon');
    duration = doubleFromJson(json, 'duration');
    quantity.value = intFromJson(json, 'quantity');
    status = objectFromJson(
      json,
      'booking_status',
      (v) => BookingStatus.fromJson(v),
    );
    user = objectFromJson(json, 'user', (v) => User.fromJson(v));
    employee = objectFromJson(json, 'employee', (v) => User.fromJson(v));
    eServices.value = listFromJson(
      json,
      'e_services',
      (data) => EService.fromJson(data),
    );

    salon = objectFromJson(json, 'salon', (v) => Salon.fromJson(v));
    address = objectFromJson(json, 'address', (v) => Address.fromJson(v));
    coupon = objectFromJson(json, 'coupon', (v) => Coupon.fromJson(v));
    payment = objectFromJson(json, 'payment', (v) => Payment.fromJson(v));
    options.value = listFromJson(
      json,
      'options',
      (data) => Option.fromJson(data),
    );
    taxes = listFromJson(json, 'taxes', (v) => Tax.fromJson(v));
    bookingAt = dateFromJson(json, 'booking_at', defaultValue: DateTime.now());
    startAt = dateFromJson(json, 'start_at', defaultValue: DateTime.now());
    endsAt = dateFromJson(json, 'ends_at', defaultValue: DateTime.now());
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (this.id.isNotEmpty) {
      data['id'] = this.id;
    }
    if (this.hint.isNotEmpty) {
      data['hint'] = this.hint;
    }
    if (this.duration > 0) {
      data['duration'] = this.duration;
    }
    if (this.quantity > 0) {
      data['quantity'] = this.quantity;
    }
    data['cancel'] = this.cancel;
    if (this.status.id.isNotEmpty) {
      data['booking_status_id'] = this.status.id;
    }
    if (this.coupon.id != null && this.coupon.id != 0) {
      data['code'] = this.coupon.code;
    }

    if (this.taxes.isNotEmpty) {
      data['taxes'] = this.taxes.map((e) => e.toJson()).toList();
    }
    if (this.options.isNotEmpty) {
      data['options'] = this.options.map((e) => e.id).toList();
    }
    if (this.user.id.isNotEmpty) {
      data['user_id'] = this.user.id;
    }
    if (this.employee.id.isNotEmpty) {
      data['employee_id'] = this.employee.id;
    }
    if (this.address.id.isNotEmpty) {
      data['address'] = this.address.toJson();
    }
    if (this.eServices.isNotEmpty) {
      data['e_services'] = this.eServices.map((e) => e.id).toList();
    }
    if (this.salon.id.isNotEmpty) {
      data['salon_id'] = this.salon.id;
    }
    if (this.payment.id.isNotEmpty) {
      data['payment'] = this.payment.toJson();
    }
    data['booking_at'] = bookingAt.toUtc().toString();
    data['start_at'] = startAt.toUtc().toString();
    data['ends_at'] = endsAt.toUtc().toString();
    return data;
  }

  bool get canBookingAtSalon {
    return this.eServices.fold<bool>(
      true,
      (previousValue, element) => previousValue && element.enableAtSalon,
    );
  }

  bool get canBookingAtCustomerAddress {
    return this.eServices.fold<bool>(
      true,
      (previousValue, element) =>
          previousValue && element.enableAtCustomerAddress,
    );
  }

  double getTotal() {
    double total = getSubtotal();
    total += getTaxesValue();
    total -= getCouponValue();
    return total;
  }

  double getTaxesValue() {
    double total = getSubtotal();
    double taxValue = 0.0;
    taxes.forEach((element) {
      if (element.type == 'percent') {
        taxValue += (total * element.value / 100);
      } else {
        taxValue += element.value;
      }
    });
    return taxValue;
  }

  double getCouponValue() {
    return coupon.value ?? 0;
  }

  double getSubtotal() {
    final seen = <String>{};
    double total = 0.0;
    final qty = quantity.value >= 1 ? quantity.value : 1;
    for (var s in eServices) {
      final key = s.id ?? s.name ?? s.hashCode.toString();
      if (seen.add(key)) total += (s.getPrice ?? 0).toDouble() * qty;
    }
    for (var o in options) {
      final key = 'opt:${o.id ?? o.name ?? o.hashCode}';
      if (seen.add(key)) total += (o.price ?? 0).toDouble() * qty;
    }
    return total;
  }

  @override
  bool operator ==(dynamic other) =>
      identical(this, other) ||
      super == other &&
          other is Booking &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          hint == other.hint &&
          cancel == other.cancel &&
          duration == other.duration &&
          quantity == other.quantity &&
          status == other.status &&
          user == other.user &&
          eServices == other.eServices &&
          salon == other.salon &&
          options == other.options &&
          taxes == other.taxes &&
          address == other.address &&
          coupon == other.coupon &&
          bookingAt == other.bookingAt &&
          startAt == other.startAt &&
          endsAt == other.endsAt &&
          payment == other.payment;

  @override
  int get hashCode =>
      super.hashCode ^
      id.hashCode ^
      hint.hashCode ^
      cancel.hashCode ^
      duration.hashCode ^
      quantity.hashCode ^
      status.hashCode ^
      user.hashCode ^
      eServices.hashCode ^
      salon.hashCode ^
      options.hashCode ^
      taxes.hashCode ^
      address.hashCode ^
      coupon.hashCode ^
      bookingAt.hashCode ^
      startAt.hashCode ^
      endsAt.hashCode ^
      payment.hashCode;
}
