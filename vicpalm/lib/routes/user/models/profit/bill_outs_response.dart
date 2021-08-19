import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

/// 提现记录返回值
class BillOutsResponse with JsonConvert<BillOutsResponse> {
  // late dynamic orderKey;
  // late dynamic orderSort;
  late String condition;
  // late dynamic filterKey;
  // late dynamic filter;
  // late dynamic extend;
  late int count;
  @JSONField(name: "list")
  late List<BillOutsResponseList> xList;
  late int index;
  late int limit;
  late int page;
  late bool jumpEnable;
  late bool jumpDisable;
  late bool firstDisable;
  late bool prevDisable;
  late bool nextDisable;
  late bool lastDisable;
  // late dynamic searchValue;
}

class BillOutsResponseList with JsonConvert<BillOutsResponseList> {
  late String id;
  late int createdTime;
  late int modifiedTime;
  late int status;
  late String code;
  late int userId;
  // late dynamic user;
  late int totalAmount;
  late int serviceAmount;
  late int realAmount;
  late String name;
  late String bankCard;
  late String bankName;
  late String bank;
  late String bankCode;
  late int isCompanyAccount;
  late String channel;
  late String trxNo;
  late String result;
  late String memo;
  // late dynamic settlements;
  late int transferAmount;
  late int taxes;
  // late dynamic openId;
  // late dynamic allianceCode;
  late String statusName;
  late String channelEnum;
  late String totalAmountYuan;
  late String isCompanyAccountEnum;
  late String serviceAmountYuan;
  late String totalServiceAmountYuan;
  late String realAmountYuan;
  late String isCompanyAccountName;
  late String taxesYuan;
  late String channelName;
}
