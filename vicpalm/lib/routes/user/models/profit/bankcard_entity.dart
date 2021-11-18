import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// 银行卡
class BankcardEntity with JsonConvert<BankcardEntity> {
  String? id;
  String? code;
  String? userCode;
  String? merchantCode;
  String? name;
  String? bankCard;
  String? bankName;
  String? bankCode;
  String? idCard;
  String? phone;
  int? isCompanyAccount;
  int? isDefault;
  String? bank;
  String? isCompanyAccountEnum;
  String? isDefaultEnum;
}
