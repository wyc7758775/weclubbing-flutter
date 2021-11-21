import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class GetClerkMerchantData with JsonConvert<GetClerkMerchantData> {
  dynamic? orderKey;
  dynamic? orderSort;
  String? condition;
  dynamic? filter;
  dynamic? extend;
  int? count;
  @JSONField(name: "list")
  List<GetClerkMerchantDataList>? xList;
  int? index;
  int? limit;
  int? page;
  bool? firstDisable;
  bool? prevDisable;
  bool? jumpDisable;
  bool? nextDisable;
  bool? lastDisable;
  bool? jumpEnable;
  dynamic? searchValue;
}

class GetClerkMerchantDataList with JsonConvert<GetClerkMerchantDataList> {
  dynamic? userId;
  dynamic? createdTime;
  dynamic? modifiedTime;
  dynamic? type;
  String? merchantCode;
  String? merchantName;
  String? merchantAddr;
  String? position;
}
