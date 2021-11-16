import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class GetClerkBooksResponseData with JsonConvert<GetClerkBooksResponseData> {
  dynamic? orderKey;
  dynamic? orderSort;
  String? condition;
  dynamic? filterKey;
  dynamic? filter;
  dynamic? extend;
  int? count;
  @JSONField(name: "list")
  List<GetClerkBooksResponseDataList>? xList;
  int? index;
  int? limit;
  int? page;
  bool? jumpEnable;
  bool? jumpDisable;
  bool? firstDisable;
  bool? prevDisable;
  bool? nextDisable;
  bool? lastDisable;
  dynamic? searchValue;
}

class GetClerkBooksResponseDataList
    with JsonConvert<GetClerkBooksResponseDataList> {
  dynamic? id;
  int? createdTime;
  dynamic? modifiedTime;
  String? userId;
  String? clerkId;
  String? name;
  String? headimg;
  String? phone;
  String? merchantCode;
  String? role;
  String? tagName;
  dynamic? focus;
  dynamic? parentUserId;
  String? status;
  String? styleType;
  int? lookEachOther;
  String? toOthersMerchantCode;
  String? toOthersClerkId;
  dynamic? position;
  dynamic? merchantName;
  int? memberCount;
  dynamic? optLimits;
  dynamic? recordLabel;
}
