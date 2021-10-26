import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/shopping_request.dart';

shoppingRequestFromJson(ShoppingRequest data, Map<String, dynamic> json) {
  if (json['carts'] != null) {
    data.carts = (json['carts'] as List).map((v) => v).toList().cast<dynamic>();
  }
  if (json['frpCode'] != null) {
    data.frpCode = json['frpCode'].toString();
  }
  if (json['vipCouponCodesPram'] != null) {
    data.vipCouponCodesPram = json['vipCouponCodesPram'].toString();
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
  if (json['isOfflinePay'] != null) {
    data.isOfflinePay = json['isOfflinePay'].toString();
  }
  return data;
}

Map<String, dynamic> shoppingRequestToJson(ShoppingRequest entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['carts'] = entity.carts;
  data['frpCode'] = entity.frpCode;
  data['vipCouponCodesPram'] = entity.vipCouponCodesPram;
  data['openId'] = entity.openId;
  data['appId'] = entity.appId;
  data['channel'] = entity.channel;
  data['bankCard'] = entity.bankCard;
  data['deductBalance'] = entity.deductBalance;
  data['password'] = entity.password;
  data['cleartext'] = entity.cleartext;
  data['isOfflinePay'] = entity.isOfflinePay;
  return data;
}
