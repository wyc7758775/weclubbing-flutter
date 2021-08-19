import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

///计算出账金额、手续费
class UserPayAllSum with JsonConvert<UserPayAllSum> {
  late int totalAmount;
  late int serviceAmount;
  late int taxAmount;
  late bool idCardOk;
  late bool licenseOk;
  late int packageAmount;
}
