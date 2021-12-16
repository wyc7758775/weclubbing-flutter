import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/spec_list_item_entity.dart';

specListItemEntityFromJson(SpecListItemEntity data, Map<String, dynamic> json) {
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['productSpecs'] != null) {
    data.productSpecs = json['productSpecs'].toString();
  }
  if (json['valueType'] != null) {
    data.valueType = json['valueType'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  return data;
}

Map<String, dynamic> specListItemEntityToJson(SpecListItemEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['code'] = entity.code;
  data['productSpecs'] = entity.productSpecs;
  data['valueType'] = entity.valueType;
  data['name'] = entity.name;
  data['id'] = entity.id;
  data['status'] = entity.status;
  return data;
}
