import 'package:com_weclubbing_vicpalm/routes/payment/models/bankcark_list_response_entity.dart';

bankcarkListResponseDataFromJson(
    BankcarkListResponseData data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['userCode'] != null) {
    data.userCode = json['userCode'].toString();
  }
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['bankCard'] != null) {
    data.bankCard = json['bankCard'].toString();
  }
  if (json['bankName'] != null) {
    data.bankName = json['bankName'].toString();
  }
  if (json['bankCode'] != null) {
    data.bankCode = json['bankCode'].toString();
  }
  if (json['idCard'] != null) {
    data.idCard = json['idCard'].toString();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['isCompanyAccount'] != null) {
    data.isCompanyAccount = json['isCompanyAccount'] is String
        ? int.tryParse(json['isCompanyAccount'])
        : json['isCompanyAccount'].toInt();
  }
  if (json['isDefault'] != null) {
    data.isDefault = json['isDefault'] is String
        ? int.tryParse(json['isDefault'])
        : json['isDefault'].toInt();
  }
  if (json['bank'] != null) {
    data.bank = json['bank'].toString();
  }
  if (json['isCompanyAccountEnum'] != null) {
    data.isCompanyAccountEnum = json['isCompanyAccountEnum'].toString();
  }
  if (json['isDefaultEnum'] != null) {
    data.isDefaultEnum = json['isDefaultEnum'].toString();
  }
  return data;
}

Map<String, dynamic> bankcarkListResponseDataToJson(
    BankcarkListResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['code'] = entity.code;
  data['userCode'] = entity.userCode;
  data['merchantCode'] = entity.merchantCode;
  data['name'] = entity.name;
  data['bankCard'] = entity.bankCard;
  data['bankName'] = entity.bankName;
  data['bankCode'] = entity.bankCode;
  data['idCard'] = entity.idCard;
  data['phone'] = entity.phone;
  data['isCompanyAccount'] = entity.isCompanyAccount;
  data['isDefault'] = entity.isDefault;
  data['bank'] = entity.bank;
  data['isCompanyAccountEnum'] = entity.isCompanyAccountEnum;
  data['isDefaultEnum'] = entity.isDefaultEnum;
  return data;
}
