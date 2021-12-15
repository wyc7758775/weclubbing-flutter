import 'package:com_weclubbing_vicpalm/routes/im/models/get_self_im_info_entity.dart';

getSelfImInfoDataFromJson(GetSelfImInfoData data, Map<String, dynamic> json) {
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['userId'] != null) {
    data.userId = json['userId'].toString();
  }
  if (json['nickname'] != null) {
    data.nickname = json['nickname'].toString();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['headimg'] != null) {
    data.headimg = json['headimg'].toString();
  }
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['merchantPhone'] != null) {
    data.merchantPhone = json['merchantPhone'].toString();
  }
  if (json['merchantName'] != null) {
    data.merchantName = json['merchantName'].toString();
  }
  return data;
}

Map<String, dynamic> getSelfImInfoDataToJson(GetSelfImInfoData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['status'] = entity.status;
  data['userId'] = entity.userId;
  data['nickname'] = entity.nickname;
  data['phone'] = entity.phone;
  data['headimg'] = entity.headimg;
  data['merchantCode'] = entity.merchantCode;
  data['merchantPhone'] = entity.merchantPhone;
  data['merchantName'] = entity.merchantName;
  return data;
}
