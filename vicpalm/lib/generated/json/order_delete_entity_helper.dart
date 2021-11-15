import 'package:com_weclubbing_vicpalm/routes/order/models/order_delete_entity.dart';

orderDeleteEntityFromJson(OrderDeleteEntity data, Map<String, dynamic> json) {
  if (json['result'] != null) {
    data.result = json['result'];
  }
  if (json['data'] != null) {
    data.data = json['data'];
  }
  if (json['resultCode'] != null) {
    data.resultCode = json['resultCode'].toString();
  }
  if (json['message'] != null) {
    data.message = json['message'].toString();
  }
  return data;
}

Map<String, dynamic> orderDeleteEntityToJson(OrderDeleteEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['result'] = entity.result;
  data['data'] = entity.data;
  data['resultCode'] = entity.resultCode;
  data['message'] = entity.message;
  return data;
}
