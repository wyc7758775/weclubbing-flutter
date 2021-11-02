import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class GetVideoPlazaListResponseData
    with JsonConvert<GetVideoPlazaListResponseData> {
  // dynamic? orderKey;
  // dynamic? orderSort;
  String? condition;

  // dynamic? filterKey;
  // dynamic? filter;
  // dynamic? extend;
  int? count;
  @JSONField(name: "list")
  List<GetVideoPlazaListItem>? xList;
  int? index;
  int? limit;
  int? page;
  bool? jumpDisable;
  bool? firstDisable;
  bool? prevDisable;
  bool? jumpEnable;
  bool? nextDisable;
  bool? lastDisable;
// dynamic? searchValue;
}

///
class GetVideoPlazaListItem with JsonConvert<GetVideoPlazaListItem> {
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
  GetVideoPlazaListItemOrderEvent? orderEvent;
  int? playVolume;
  int? collect;
}

class GetVideoPlazaListItemJsonUrlItem
    with JsonConvert<GetVideoPlazaListItemJsonUrlItem> {
  String? type;
  String? image;
  String? value;
}

class GetVideoPlazaListItemOrderEvent
    with JsonConvert<GetVideoPlazaListItemOrderEvent> {
  String? name;
  String? image;
  int? minPrice;
  String? eventType;
  String? code;
  String? typeCode;
  String? eventTypeName;
}
