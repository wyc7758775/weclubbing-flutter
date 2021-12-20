import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class LiveGetShortVideoListEntity
    with JsonConvert<LiveGetShortVideoListEntity> {
  String? orderKey;
  String? orderSort;
  String? condition;
  String? filterKey;
  String? filter;
  String? extend;
  int? count;
  @JSONField(name: "list")
  List<LiveGetShortVideoListItem>? xList;
  int? index;
  int? limit;
  int? page;
  bool? jumpDisable;
  bool? firstDisable;
  bool? prevDisable;
  bool? nextDisable;
  bool? lastDisable;
  bool? jumpEnable;
  String? searchValue;
}

class LiveGetShortVideoListItem with JsonConvert<LiveGetShortVideoListItem> {
  int? id;
  String? createdTime;
  String? modifiedTime;
  String? merchantCode;
  String? merchantName;
  String? type;
  String? newsType;
  String? typeName;
  String? eventCodes;
  String? description;
  String? title;
  String? url;
  String? jsonUrl;
  String? merchantHeadImg;
  int? isDraft;
  int? status;
  String? coverImg;
  String? userId;
  String? reasonUrl;
  String? reason;
  int? clerk;
  String? vsPcPubType;
  LiveGetShortVideoListItemOrderEvent? orderEvent;
  int? playVolume;
  int? collect;
}

class LiveGetShortVideoListItemOrderEvent
    with JsonConvert<LiveGetShortVideoListItemOrderEvent> {
  String? name;
  String? image;
  int? minPrice;
  String? eventType;
  String? code;
  String? typeCode;
  String? eventTypeName;
}
