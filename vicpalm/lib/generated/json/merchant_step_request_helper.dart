import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/merchant_step_request.dart';

merchantStepRequestFromJson(
    MerchantStepRequest data, Map<String, dynamic> json) {
  if (json['stepCode'] != null) {
    data.stepCode = json['stepCode'].toString();
  }
  if (json['frpCode'] != null) {
    data.frpCode = json['frpCode'].toString();
  }
  if (json['openId'] != null) {
    data.openId = json['openId'].toString();
  }
  if (json['appId'] != null) {
    data.appId = json['appId'].toString();
  }
  if (json['channel'] != null) {
    data.channel = json['channel'].toString();
  }
  if (json['bankCard'] != null) {
    data.bankCard = json['bankCard'].toString();
  }
  return data;
}

Map<String, dynamic> merchantStepRequestToJson(MerchantStepRequest entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['stepCode'] = entity.stepCode;
  data['frpCode'] = entity.frpCode;
  data['openId'] = entity.openId;
  data['appId'] = entity.appId;
  data['channel'] = entity.channel;
  data['bankCard'] = entity.bankCard;
  return data;
}
