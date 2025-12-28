import 'e_service_model.dart';
import 'option_model.dart';
import 'parents/model.dart';

class Favorite extends Model {
  String id = '';
  EService eService = EService();
  List<Option> options = [];
  String userId = '';

  Favorite({String? id, EService? eService, List<Option>? options, String? userId}) {
    this.id = id ?? '';
    this.eService = eService ?? EService();
    this.options = options ?? [];
    this.userId = userId ?? '';
  }

  Favorite.fromJson(Map<String, dynamic> json) {
    super.fromJson(json);
    eService = objectFromJson(json, 'e_service', (v) => EService.fromJson(v));
    options = listFromJson(json, 'options', (v) => Option.fromJson(v));
    userId = stringFromJson(json, 'user_id');
  }

  Map<String, dynamic> toJson() {
    var map = new Map<String, dynamic>();
    map["id"] = id;
    map["e_service_id"] = eService.id;
    map["user_id"] = userId;
    if (options.isNotEmpty) {
      map["options"] = options.map((element) => element.id).toList();
    }
    return map;
  }
}
