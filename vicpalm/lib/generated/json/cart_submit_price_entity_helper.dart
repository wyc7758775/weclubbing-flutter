import 'package:com_weclubbing_vicpalm/routes/order/models/cart_submit_price_entity.dart';

cartSubmitPriceEntityFromJson(
    CartSubmitPriceEntity data, Map<String, dynamic> json) {
  if (json['totalPrice'] != null) {
    data.totalPrice = json['totalPrice'] is String
        ? double.tryParse(json['totalPrice'])
        : json['totalPrice'].toDouble();
  }
  if (json['totalOrigin'] != null) {
    data.totalOrigin = json['totalOrigin'] is String
        ? double.tryParse(json['totalOrigin'])
        : json['totalOrigin'].toDouble();
  }
  if (json['totalDiscount'] != null) {
    data.totalDiscount = json['totalDiscount'] is String
        ? double.tryParse(json['totalDiscount'])
        : json['totalDiscount'].toDouble();
  }
  if (json['totalLogistics'] != null) {
    data.totalLogistics = json['totalLogistics'] is String
        ? double.tryParse(json['totalLogistics'])
        : json['totalLogistics'].toDouble();
  }
  if (json['totalDamage'] != null) {
    data.totalDamage = json['totalDamage'] is String
        ? double.tryParse(json['totalDamage'])
        : json['totalDamage'].toDouble();
  }
  if (json['vipDicount'] != null) {
    data.vipDicount = json['vipDicount'] is String
        ? double.tryParse(json['vipDicount'])
        : json['vipDicount'].toDouble();
  }
  if (json['vipBalance'] != null) {
    data.vipBalance = json['vipBalance'] is String
        ? double.tryParse(json['vipBalance'])
        : json['vipBalance'].toDouble();
  }
  return data;
}

Map<String, dynamic> cartSubmitPriceEntityToJson(CartSubmitPriceEntity entity) {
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
