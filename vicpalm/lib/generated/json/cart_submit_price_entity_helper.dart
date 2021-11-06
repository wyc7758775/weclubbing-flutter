import 'package:com_weclubbing_vicpalm/routes/order/models/cart_submit_price_entity.dart';

cartSubmitPriceEntityEntityFromJson(
    CartSubmitPriceEntityEntity data, Map<String, dynamic> json) {
  if (json['totalPrice'] != null) {
    data.totalPrice = json['totalPrice'] is String
        ? int.tryParse(json['totalPrice'])
        : json['totalPrice'].toInt();
  }
  if (json['totalOrigin'] != null) {
    data.totalOrigin = json['totalOrigin'] is String
        ? int.tryParse(json['totalOrigin'])
        : json['totalOrigin'].toInt();
  }
  if (json['totalDiscount'] != null) {
    data.totalDiscount = json['totalDiscount'] is String
        ? int.tryParse(json['totalDiscount'])
        : json['totalDiscount'].toInt();
  }
  if (json['totalLogistics'] != null) {
    data.totalLogistics = json['totalLogistics'] is String
        ? int.tryParse(json['totalLogistics'])
        : json['totalLogistics'].toInt();
  }
  if (json['totalDamage'] != null) {
    data.totalDamage = json['totalDamage'] is String
        ? int.tryParse(json['totalDamage'])
        : json['totalDamage'].toInt();
  }
  if (json['vipDicount'] != null) {
    data.vipDicount = json['vipDicount'] is String
        ? int.tryParse(json['vipDicount'])
        : json['vipDicount'].toInt();
  }
  if (json['vipBalance'] != null) {
    data.vipBalance = json['vipBalance'] is String
        ? int.tryParse(json['vipBalance'])
        : json['vipBalance'].toInt();
  }
  return data;
}

Map<String, dynamic> cartSubmitPriceEntityEntityToJson(
    CartSubmitPriceEntityEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['totalPrice'] = entity.totalPrice;
  data['totalOrigin'] = entity.totalOrigin;
  data['totalDiscount'] = entity.totalDiscount;
  data['totalLogistics'] = entity.totalLogistics;
  data['totalDamage'] = entity.totalDamage;
  data['vipDicount'] = entity.vipDicount;
  data['vipBalance'] = entity.vipBalance;
  return data;
}
