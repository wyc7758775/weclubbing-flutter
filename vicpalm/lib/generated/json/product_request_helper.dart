import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/product_request.dart';

productRequestFromJson(ProductRequest data, Map<String, dynamic> json) {
  if (json['orderCode'] != null) {
    data.orderCode = json['orderCode'].toString();
  }
  if (json['openId'] != null) {
    data.openId = json['openId'].toString();
  }
  if (json['appId'] != null) {
    data.appId = json['appId'].toString();
  }
  if (json['frpCode'] != null) {
    data.frpCode = json['frpCode'].toString();
  }
  if (json['channel'] != null) {
    data.channel = json['channel'].toString();
  }
  if (json['bankCard'] != null) {
    data.bankCard = json['bankCard'].toString();
  }
  if (json['deductBalance'] != null) {
    data.deductBalance = json['deductBalance'] is String
        ? int.tryParse(json['deductBalance'])
        : json['deductBalance'].toInt();
  }
  if (json['password'] != null) {
    data.password = json['password'] is String
        ? int.tryParse(json['password'])
        : json['password'].toInt();
  }
  if (json['cleartext'] != null) {
    data.cleartext = json['cleartext'] is String
        ? int.tryParse(json['cleartext'])
        : json['cleartext'].toInt();
  }
  return data;
}

Map<String, dynamic> productRequestToJson(ProductRequest entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['orderCode'] = entity.orderCode;
  data['openId'] = entity.openId;
  data['appId'] = entity.appId;
  data['frpCode'] = entity.frpCode;
  data['channel'] = entity.channel;
  data['bankCard'] = entity.bankCard;
  data['deductBalance'] = entity.deductBalance;
  data['password'] = entity.password;
  data['cleartext'] = entity.cleartext;
  return data;
}
