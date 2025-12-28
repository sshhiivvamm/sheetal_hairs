import 'parents/model.dart';

class Global extends Model {
  String mockBaseUrl = '';
  String laravelBaseUrl = '';
  String apiPath = '';
  int received = 0;
  int accepted = 0;
  int onTheWay = 0;
  int ready = 0;
  int inProgress = 0;
  int done = 0;
  int failed = 0;

  Global({String? mockBaseUrl, String? laravelBaseUrl, String? apiPath}) {
    this.mockBaseUrl = mockBaseUrl ?? '';
    this.laravelBaseUrl = laravelBaseUrl ?? '';
    this.apiPath = apiPath ?? '';
  }

  Global.fromJson(Map<String, dynamic> json) {
    mockBaseUrl = json['mock_base_url'].toString();
    laravelBaseUrl = json['laravel_base_url'].toString();
    apiPath = json['api_path'].toString();
    received = intFromJson(json, 'received');
    accepted = intFromJson(json, 'accepted');
    onTheWay = intFromJson(json, 'on_the_way');
    ready = intFromJson(json, 'ready');
    inProgress = intFromJson(json, 'in_progress');
    done = intFromJson(json, 'done');
    failed = intFromJson(json, 'failed');
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['mock_base_url'] = this.mockBaseUrl;
    data['laravel_base_url'] = this.laravelBaseUrl;
    data['api_path'] = this.apiPath;
    return data;
  }
}
