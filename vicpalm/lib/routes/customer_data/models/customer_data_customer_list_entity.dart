import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

/// 商家客户列表
class CustomerDataCustomerListDataEntity
    with JsonConvert<CustomerDataCustomerListDataEntity> {
  // dynamic? orderKey;
  // dynamic? orderSort;
  // String? condition;
  // dynamic? filterKey;
  // dynamic? filter;
  // dynamic? extend;

  ///
  int? count;

  ///
  @JSONField(name: "list")
  List<CustomerDataCustomerListItem>? xList;

  ///
  int? index;

  ///
  int? limit;

  ///
  int? page;

  ///
  bool? jumpDisable;

  ///
  bool? firstDisable;

  ///
  bool? prevDisable;

  ///
  bool? nextDisable;

  ///
  bool? lastDisable;

  ///
  bool? jumpEnable;

  ///
// dynamic? searchValue;
}

///
class CustomerDataCustomerListItem
    with JsonConvert<CustomerDataCustomerListItem> {
  ///
  int? id;

  ///
  String? userId;

  ///
  String? targetId;

  ///
  String? merchantCode;

  ///
  String? headImg;

  ///
  String? phone;

  ///
  String? name;

  ///
  String? customerId;

  ///
  String? customer;

  ///
  String? customerHeadimg;

  ///
  String? role;

  ///
  String? addr;

  ///
  String? keyPoint;

  ///
  int? views;

  ///
  int? time;

  ///
  int? viewUserCount;

  ///
  int? stayTime;

  ///
  int? shares;

  ///
  int? customerNum;

  ///
  int? lastViewTime;

  ///
  int? income;

  ///
  int? amount;

  ///
  int? orderCount;

  ///
  @JSONField(name: "parent_income")
  int? parentIncome;

  ///
  @JSONField(name: "merchant_income")
  int? merchantIncome;

  ///
  @JSONField(name: "clerk_income")
  int? clerkIncome;

  ///
  @JSONField(name: "latest_buy_time")
  int? latestBuyTime;

  ///
  String? title;

  ///
  int? liveShares;

  ///
  int? orderShares;

  ///
  int? clerkShares;

  ///
  int? newsShares;

  ///
  int? merchantShares;

  ///
  int? userCount;
}
