/*
 * File name: e_service_model.dart
 * Last modified: 2022.03.11 at 22:33:38
 * Author: SmarterVision - https://codecanyon.net/user/smartervision
 * Copyright (c) 2022
 */

import 'category_model.dart';
import 'media_model.dart';
import 'option_group_model.dart';
import 'parents/model.dart';
import 'salon_model.dart';

class EService extends Model {
  String id = '';
  String name = '';
  String description = '';
  List<Media> images = [];
  double price = 0.0;
  double discountPrice = 0.0;
  String duration = '';
  bool featured = false;
  bool enableBooking = false;
  bool enableAtSalon = false;
  bool enableAtCustomerAddress = false;
  bool isFavorite = false;
  List<Category> categories = [];
  List<Category> subCategories = [];
  List<OptionGroup> optionGroups = [];
  Salon salon = Salon();

  EService({
      String? id,
      String? name,
      String? description,
      List<Media>? images,
      double? price,
      double? discountPrice,
      String? duration,
      bool? featured,
      bool? enableBooking,
      bool? enableAtSalon,
      bool? enableAtCustomerAddress,
      bool? isFavorite,
      List<Category>? categories,
      List<Category>? subCategories,
      List<OptionGroup>? optionGroups,
      Salon? salon}) {
    this.id = id ?? '';
    this.name = name ?? '';
    this.description = description ?? '';
    this.images = images ?? [];
    this.price = price ?? 0.0;
    this.discountPrice = discountPrice ?? 0.0;
    this.duration = duration ?? '';
    this.featured = featured ?? false;
    this.enableBooking = enableBooking ?? false;
    this.enableAtSalon = enableAtSalon ?? false;
    this.enableAtCustomerAddress = enableAtCustomerAddress ?? false;
    this.isFavorite = isFavorite ?? false;
    this.categories = categories ?? [];
    this.subCategories = subCategories ?? [];
    this.optionGroups = optionGroups ?? [];
    this.salon = salon ?? Salon();
  }

  EService.fromJson(Map<String, dynamic> json) {
    super.fromJson(json);
    name = transStringFromJson(json, 'name');
    description = transStringFromJson(json, 'description');
    images = mediaListFromJson(json, 'images');
    price = doubleFromJson(json, 'price');
    discountPrice = doubleFromJson(json, 'discount_price');
    duration = durationFromJson(json, 'duration');
    featured = boolFromJson(json, 'featured');
    enableBooking = boolFromJson(json, 'enable_booking');
    enableAtSalon = boolFromJson(json, 'enable_at_salon');
    enableAtCustomerAddress = boolFromJson(json, 'enable_at_customer_address');
    isFavorite = boolFromJson(json, 'is_favorite');
    categories = listFromJson<Category>(json, 'categories', (value) => Category.fromJson(value));
    subCategories = listFromJson<Category>(json, 'sub_categories', (value) => Category.fromJson(value));
    optionGroups = listFromJson<OptionGroup>(json, 'option_groups', (value) => OptionGroup.fromJson(value, eServiceId: id));
    salon = objectFromJson(json, 'salon', (value) => Salon.fromJson(value));
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (id.isNotEmpty) data['id'] = this.id;
    if (name.isNotEmpty) data['name'] = this.name;
    if (this.description.isNotEmpty) data['description'] = this.description;
    if (this.price > 0) data['price'] = this.price;
    if (discountPrice > 0) data['discount_price'] = this.discountPrice;
    if (duration.isNotEmpty) data['duration'] = this.duration;
    data['featured'] = this.featured;
    data['enable_booking'] = this.enableBooking;
    data['enable_at_salon'] = this.enableAtSalon;
    data['enable_at_customer_address'] = this.enableAtCustomerAddress;
    data['is_favorite'] = this.isFavorite;
    if (this.categories.isNotEmpty) {
      data['categories'] = this.categories.map((v) => v.id).toList();
    }
    if (this.images.isNotEmpty) {
      data['image'] = this.images.map((v) => v.toJson()).toList();
    }
    if (this.subCategories.isNotEmpty) {
      data['sub_categories'] = this.subCategories.map((v) => v.toJson()).toList();
    }
    if (this.optionGroups.isNotEmpty) {
      data['option_groups'] = this.optionGroups.map((v) => v.toJson()).toList();
    }
    if (this.salon.hasData) {
      data['salon_id'] = this.salon.id;
    }
    return data;
  }

  String get firstImageUrl => this.images.isNotEmpty ? this.images.first.url : '';

  String get firstImageThumb => this.images.isNotEmpty ? this.images.first.thumb : '';

  String get firstImageIcon => this.images.isNotEmpty ? this.images.first.icon : '';

  @override
  bool get hasData {
    return id.isNotEmpty && name.isNotEmpty && description.isNotEmpty;
  }

  /*
  * Get the real price of the service
  * when the discount not set, then it return the price
  * otherwise it return the discount price instead
  * */
  double get getPrice {
    return discountPrice > 0 ? discountPrice : price;
  }

  /*
  * Get discount price
  * */
  double get getOldPrice {
    return discountPrice > 0 ? price : 0;
  }

  @override
  bool operator ==(dynamic other) =>
      identical(this, other) ||
      super == other &&
          other is EService &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          description == other.description &&
          isFavorite == other.isFavorite &&
          enableBooking == other.enableBooking &&
          categories == other.categories &&
          subCategories == other.subCategories &&
          salon == other.salon;

  @override
  int get hashCode =>
      super.hashCode ^
      id.hashCode ^
      name.hashCode ^
      description.hashCode ^
      salon.hashCode ^
      categories.hashCode ^
      subCategories.hashCode ^
      isFavorite.hashCode ^
      enableBooking.hashCode;
}
