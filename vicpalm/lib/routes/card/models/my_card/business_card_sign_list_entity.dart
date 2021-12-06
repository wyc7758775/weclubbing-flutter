import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class BusinessCardSignListEntity with JsonConvert<BusinessCardSignListEntity> {
  dynamic orderKey;
  dynamic orderSort;
  String? condition;
  dynamic filterKey;
  dynamic filter;
  dynamic extend;
  int? count;
  @JSONField(name: "list")
  List<BusinessCardSignListList>? xList;
  int? index;
  int? limit;
  int? page;
  bool? jumpEnable;
  bool? jumpDisable;
  bool? firstDisable;
  bool? prevDisable;
  bool? nextDisable;
  bool? lastDisable;
  dynamic searchValue;
}

class BusinessCardSignListList with JsonConvert<BusinessCardSignListList> {
  String? id;
  dynamic createdTime;
  dynamic modifiedTime;
  String? clerkId;
  String? title;
  String? content;
  dynamic url;
  String? userId;
  String? type;
}
