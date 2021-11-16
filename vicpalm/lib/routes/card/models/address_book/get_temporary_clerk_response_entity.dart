import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class GetTemporaryClerkResponseData
    with JsonConvert<GetTemporaryClerkResponseData> {
  dynamic? orderKey;
  dynamic? orderSort;
  String? condition;
  dynamic? filter;
  dynamic? extend;
  int? count;
  @JSONField(name: "list")
  List<GetTemporaryClerkResponseDataList>? xList;
  int? index;
  int? limit;
  int? page;
  bool? jumpDisable;
  bool? nextDisable;
  bool? lastDisable;
  bool? prevDisable;
  bool? firstDisable;
  bool? jumpEnable;
  dynamic? searchValue;
}

class GetTemporaryClerkResponseDataList
    with JsonConvert<GetTemporaryClerkResponseDataList> {
  int? id;
  dynamic? existCount;
  String? createdTime;
  String? modifiedTime;
  String? status;
  String? operatorUserId;
  String? name;
  String? company;
  String? phone;
  dynamic? email;
  String? addr;
  String? position;
  dynamic? qq;
  String? wx;
  dynamic? hot;
  dynamic? shares;
  String? headimg;
  String? type;
  dynamic? operatorClerkMerchantCode;
  dynamic? clerkskinUrl;
  dynamic? styleType;
  dynamic? styleId;
  dynamic? bgskinUrl;
  @JSONField(name: "relevance_userId")
  dynamic? relevanceUserid;
  @JSONField(name: "relevance_merchantCode")
  dynamic? relevanceMerchantcode;
}
