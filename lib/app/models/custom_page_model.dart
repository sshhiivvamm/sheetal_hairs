import 'parents/model.dart';

class CustomPage extends Model {
  String id = '';
  String title = '';
  String content = '';
  DateTime updatedAt = DateTime.now();

  CustomPage({String? id, String? title, String? content, DateTime? updatedAt}) {
    this.id = id ?? '';
    this.title = title ?? '';
    this.content = content ?? '';
    this.updatedAt = updatedAt ?? DateTime.now();
  }

  CustomPage.fromJson(Map<String, dynamic> json) {
    super.fromJson(json);
    title = transStringFromJson(json, 'title');
    content = transStringFromJson(json, 'content');
    updatedAt = dateFromJson(json, 'updated_at');
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['title'] = this.title;
    data['content'] = this.content;
    data['updated_at'] = this.updatedAt;
    return data;
  }

  @override
  bool operator ==(dynamic other) =>
      identical(this, other) ||
      super == other &&
          other is CustomPage &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          title == other.title &&
          content == other.content &&
          updatedAt == other.updatedAt;

  @override
  int get hashCode => super.hashCode ^ id.hashCode ^ title.hashCode ^ content.hashCode ^ updatedAt.hashCode;
}
