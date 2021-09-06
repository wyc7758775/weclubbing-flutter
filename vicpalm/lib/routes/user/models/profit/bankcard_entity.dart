import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// 银行卡
class BankcardEntity with JsonConvert<BankcardEntity> {
  String? id;
  late String code;
  late String userCode;
  // late dynamic merchantCode;
  late String name;
  String? bankCard;
  // late dynamic bankName;
  // late dynamic bankCode;
  late String idCard;
  late String phone;
  late int isCompanyAccount;
  late int isDefault;
  String? bank;
  late String isCompanyAccountEnum;
  late String isDefaultEnum;
}
