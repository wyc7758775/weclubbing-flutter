import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class PayPackageResponseData with JsonConvert<PayPackageResponseData> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? code;
  int? totalAmount;
  int? serviceAmount;
  String? channel;
  dynamic? trxNo;
  dynamic? result;
  String? memo;
  int? userId;
  dynamic? user;
  dynamic? settlements;
  String? notifyUrl;
  String? channelEnum;
  String? statusName;
  String? totalAmountYuan;
  String? channelName;
  String? serviceAmountYuan;
}
