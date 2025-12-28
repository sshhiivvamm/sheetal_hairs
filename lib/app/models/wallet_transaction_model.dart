import 'dart:math';

import 'parents/model.dart';
import 'user_model.dart';

enum TransactionActions { CREDIT, DEBIT }

class WalletTransaction extends Model {
  String id = '';
  double amount = 0.0;
  String description = '';
  TransactionActions action = TransactionActions.CREDIT;
  DateTime dateTime = DateTime.now();
  User user = User();

  WalletTransaction({String? id, double? amount, String? description, TransactionActions? action, User? user}) {
    this.id = id ?? '';
    this.amount = amount ?? 0.0;
    this.description = description ?? '';
    this.action = action ?? TransactionActions.CREDIT;
    this.user = user ?? User();
  }

  WalletTransaction.fromJson(Map<String, dynamic> json) {
    super.fromJson(json);
    description = stringFromJson(json, 'description');
    amount = doubleFromJson(json, 'amount');
    user = objectFromJson(json, 'user', (value) => User.fromJson(value));
    dateTime = dateFromJson(json, 'created_at', defaultValue: DateTime.now());
    if (json.isNotEmpty) {
      if (json['action'] == 'credit') {
        action = TransactionActions.CREDIT;
      } else if (json['action'] == 'debit') {
        action = TransactionActions.DEBIT;
      }
    }
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = this.id;
    data['amount'] = this.amount;
    data['description'] = this.description;
    data['action'] = this.action;
    data['user'] = this.user;
    return data;
  }

  String getDescription() {
    return description.substring(description.length - min(description.length, 20), description.length);
  }
}
