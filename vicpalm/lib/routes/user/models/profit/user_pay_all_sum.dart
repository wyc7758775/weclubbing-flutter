import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

///计算出账金额、手续费
class UserPayAllSum with JsonConvert<UserPayAllSum> {
  int? totalAmount;
  int? serviceAmount;
  int? taxAmount;
  bool? idCardOk;
  bool? licenseOk;
  int? packageAmount;
}
