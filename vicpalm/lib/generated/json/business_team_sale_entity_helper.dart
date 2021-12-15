import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_sale_entity.dart';

businessTeamSaleEntityFromJson(
    BusinessTeamSaleEntity data, Map<String, dynamic> json) {
  if (json['orderAmount'] != null) {
    data.orderAmount = json['orderAmount'] is String
        ? int.tryParse(json['orderAmount'])
        : json['orderAmount'].toInt();
  }
  if (json['orderCount'] != null) {
    data.orderCount = json['orderCount'] is String
        ? int.tryParse(json['orderCount'])
        : json['orderCount'].toInt();
  }
  return data;
}

Map<String, dynamic> businessTeamSaleEntityToJson(
    BusinessTeamSaleEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['orderAmount'] = entity.orderAmount;
  data['orderCount'] = entity.orderCount;
  return data;
}
