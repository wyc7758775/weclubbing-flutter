import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

/// 提现记录返回值
class BillOutsResponse with JsonConvert<BillOutsResponse> {
  // dynamic orderKey;
  // dynamic orderSort;
  String? condition;
  // dynamic filterKey;
  // dynamic filter;
  // dynamic extend;
  int? count;
  @JSONField(name: "list")
  late List<BillOutsResponseList> xList;
  int? index;
  int? limit;
  int? page;
  bool? jumpEnable;
  bool? jumpDisable;
  bool? firstDisable;
  bool? prevDisable;
  bool? nextDisable;
  bool? lastDisable;
  // dynamic searchValue;
}

class BillOutsResponseList with JsonConvert<BillOutsResponseList> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? code;
  int? userId;
  // dynamic user;
  int? totalAmount;
  int? serviceAmount;
  int? realAmount;
  String? name;
  String? bankCard;
  String? bankName;
  String? bank;
  String? bankCode;
  int? isCompanyAccount;
  String? channel;
  String? trxNo;
  String? result;
  String? memo;
  // dynamic settlements;
  int? transferAmount;
  int? taxes;
  // dynamic openId;
  // dynamic allianceCode;
  String? statusName;
  String? channelEnum;
  String? totalAmountYuan;
  String? isCompanyAccountEnum;
  String? serviceAmountYuan;
  String? totalServiceAmountYuan;
  String? realAmountYuan;
  String? isCompanyAccountName;
  String? taxesYuan;
  String? channelName;
}
