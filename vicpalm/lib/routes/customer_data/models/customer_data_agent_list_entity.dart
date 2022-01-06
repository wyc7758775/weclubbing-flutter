import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

/// 代理商数据
class CustomerDataAgentListDataEntity
    with JsonConvert<CustomerDataAgentListDataEntity> {
  // dynamic? orderKey;
  // dynamic? orderSort;

  ///
  bool? nextDisable;

  ///
  int? count;

  ///
  int? index;

  ///
  @JSONField(name: "list")
  List<CustomerDataAgentListItem>? xList;

  // dynamic? filterKey;
  // dynamic? filter;
  // dynamic? extend;

  ///
  String? condition;

  ///
  bool? jumpEnable;

  ///
  bool? prevDisable;

  ///
  int? limit;

  ///
  bool? jumpDisable;

  ///
  int? page;

  // dynamic? searchValue;

  ///
  bool? firstDisable;

  ///
  bool? lastDisable;
}

///
class CustomerDataAgentListItem with JsonConvert<CustomerDataAgentListItem> {
  ///
  int? amount;

  ///
  String? address;

  ///
  String? headImg;

  ///
  String? lng;

  ///
  int? agentProductCount;

  ///
  int? orderCount;

  ///
  String? type;

  ///
  String? userName;

  ///
  String? userId;

  ///
  String? merchantName;

  ///
  int? storeIncome;

  ///
  String? slaveMerchant;

  ///
  int? userCount;

  ///
  String? phone;

  ///
  String? masterMerchant;

  ///
  int? time;

  ///
  String? lat;
}
