import 'package:com_weclubbing_vicpalm/routes/user/models/radar_merchant_main_store_entity.dart';

radarMerchantMainStoreEntityFromJson(
    RadarMerchantMainStoreEntity data, Map<String, dynamic> json) {
  if (json['newBrancheCustomerNum'] != null) {
    data.newBrancheCustomerNum = json['newBrancheCustomerNum'] is String
        ? int.tryParse(json['newBrancheCustomerNum'])
        : json['newBrancheCustomerNum'].toInt();
  }
  if (json['amount'] != null) {
    data.amount = json['amount'] is String
        ? int.tryParse(json['amount'])
        : json['amount'].toInt();
  }
  if (json['brancheCount'] != null) {
    data.brancheCount = json['brancheCount'] is String
        ? int.tryParse(json['brancheCount'])
        : json['brancheCount'].toInt();
  }
  if (json['newCustomerNum'] != null) {
    data.newCustomerNum = json['newCustomerNum'] is String
        ? int.tryParse(json['newCustomerNum'])
        : json['newCustomerNum'].toInt();
  }
  if (json['brancheStoreIncome'] != null) {
    data.brancheStoreIncome = json['brancheStoreIncome'] is String
        ? int.tryParse(json['brancheStoreIncome'])
        : json['brancheStoreIncome'].toInt();
  }
  if (json['newBrancheCount'] != null) {
    data.newBrancheCount = json['newBrancheCount'] is String
        ? int.tryParse(json['newBrancheCount'])
        : json['newBrancheCount'].toInt();
  }
  if (json['brancheAmount'] != null) {
    data.brancheAmount = json['brancheAmount'] is String
        ? int.tryParse(json['brancheAmount'])
        : json['brancheAmount'].toInt();
  }
  return data;
}

Map<String, dynamic> radarMerchantMainStoreEntityToJson(
    RadarMerchantMainStoreEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['newBrancheCustomerNum'] = entity.newBrancheCustomerNum;
  data['amount'] = entity.amount;
  data['brancheCount'] = entity.brancheCount;
  data['newCustomerNum'] = entity.newCustomerNum;
  data['brancheStoreIncome'] = entity.brancheStoreIncome;
  data['newBrancheCount'] = entity.newBrancheCount;
  data['brancheAmount'] = entity.brancheAmount;
  return data;
}
