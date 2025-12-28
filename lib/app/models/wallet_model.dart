import 'dart:math';

import '../../common/uuid.dart';
import 'parents/model.dart';

class Wallet extends Model {
  String id = '';
  String name = '';
  double balance = 0.0;

  Wallet({String? id, String? name, double? balance}) {
    this.id = id ?? '';
    this.name = name ?? '';
    this.balance = balance ?? 0.0;
  }

  Wallet.fromJson(Map<String, dynamic> json) {
    super.fromJson(json);
    name = stringFromJson(json, 'name');
    balance = doubleFromJson(json, 'balance');
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (id.isNotEmpty) {
      data['id'] = this.id;
    }
    if (name.isNotEmpty) {
      data['name'] = this.name;
    }
    if (balance > 0) {
      data['balance'] = this.balance;
    }
    return data;
  }

  String getName() {
    return name.substring(name.length - min(name.length, 16), name.length);
  }

  String getId() {
    if (Uuid.isUuid(id)) {
      return id.substring(0, 3) +
          ' . . . ' +
          id.substring(id.length - 5, id.length);
    } else {
      return id;
    }
  }
}
