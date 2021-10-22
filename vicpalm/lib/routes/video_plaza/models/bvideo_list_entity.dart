import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class BvideoListEntity with JsonConvert<BvideoListEntity> {
  // dynamic? orderKey;
  // dynamic? orderSort;
  String? condition;
  // dynamic? filterKey;
  // dynamic? filter;
  // dynamic? extend;
  int? count;
  @JSONField(name: "list")
  List<BvideoListList>? xList;
  int? index;
  int? limit;
  int? page;
  bool? jumpEnable;
  bool? jumpDisable;
  bool? firstDisable;
  bool? prevDisable;
  bool? nextDisable;
  bool? lastDisable;
  // dynamic? searchValue;
}

class BvideoListList with JsonConvert<BvideoListList> {
  int? id;
  String? createdTime;
  String? modifiedTime;
  String? merchantCode;
  String? merchantName;
  String? type;
  String? newsType;
  String? typeName;
  String? eventCodes;
  // dynamic? description;
  //dynamic? title;
  String? url;
  String? jsonUrl;
  String? merchantHeadImg;
  int? isDraft;
  int? status;
  //dynamic? coverImg;
  String? userId;
  String? reasonUrl;
  String? reason;
  int? clerk;
  String? vsPcPubType;
  BvideoListListOrderEvent? orderEvent;
  int? playVolume;
}

class BvideoListListOrderEvent with JsonConvert<BvideoListListOrderEvent> {
  String? name;
  String? image;
  int? minPrice;
  String? eventType;
  String? code;
  String? typeCode;
  String? eventTypeName;
}
