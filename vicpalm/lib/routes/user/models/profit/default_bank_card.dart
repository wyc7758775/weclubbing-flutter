import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// 默认银行卡
class DefaultBankCard with JsonConvert<DefaultBankCard> {
  ///
  String? id;

  ///
  String? code;

  ///
  String? userCode;

  ///
  // late dynamic merchantCode;
  String? name;

  ///
  String? bankCard;

  ///
  // late dynamic bankName;
  // late dynamic bankCode;
  String? idCard;

  ///
  String? phone;

  ///
  int? isCompanyAccount;

  ///
  int? isDefault;

  /// 银行名称
  String? bank;

  ///
  String? isCompanyAccountEnum;

  ///
  String? isDefaultEnum;
}
