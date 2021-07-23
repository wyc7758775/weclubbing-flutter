import 'package:com_weclubbing_vicpalm/routes/sign/models/sign_in_open_id_response_entity_entity.dart';

signInOpenIdResponseEntityEntityFromJson(
    SignInOpenIdResponseEntityEntity data, Map<String, dynamic> json) {
  if (json['country'] != null) {
    data.country = json['country'].toString();
  }
  if (json['unionid'] != null) {
    data.unionid = json['unionid'].toString();
  }
  if (json['province'] != null) {
    data.province = json['province'].toString();
  }
  if (json['city'] != null) {
    data.city = json['city'].toString();
  }
  if (json['openid'] != null) {
    data.openid = json['openid'].toString();
  }
  if (json['sex'] != null) {
    data.sex = json['sex'].toString();
  }
  if (json['nickname'] != null) {
    data.nickname = json['nickname'].toString();
  }
  if (json['headimgurl'] != null) {
    data.headimgurl = json['headimgurl'].toString();
  }
  if (json['language'] != null) {
    data.language = json['language'].toString();
  }
  if (json['privilege'] != null) {
    data.privilege = json['privilege'].toString();
  }
  return data;
}

Map<String, dynamic> signInOpenIdResponseEntityEntityToJson(
    SignInOpenIdResponseEntityEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['country'] = entity.country;
  data['unionid'] = entity.unionid;
  data['province'] = entity.province;
  data['city'] = entity.city;
  data['openid'] = entity.openid;
  data['sex'] = entity.sex;
  data['nickname'] = entity.nickname;
  data['headimgurl'] = entity.headimgurl;
  data['language'] = entity.language;
  data['privilege'] = entity.privilege;
  return data;
}
