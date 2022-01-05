import 'package:com_weclubbing_vicpalm/routes/setting/models/setting_get_authentication_wechat_info_entity.dart';

settingGetAuthenticationWechatInfoEntityFromJson(
    SettingGetAuthenticationWechatInfoEntity data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['unionid'] != null) {
    data.unionid = json['unionid'].toString();
  }
  if (json['nickname'] != null) {
    data.nickname = json['nickname'].toString();
  }
  if (json['sex'] != null) {
    data.sex = json['sex'].toString();
  }
  if (json['headimgurl'] != null) {
    data.headimgurl = json['headimgurl'].toString();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  return data;
}

Map<String, dynamic> settingGetAuthenticationWechatInfoEntityToJson(
    SettingGetAuthenticationWechatInfoEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['unionid'] = entity.unionid;
  data['nickname'] = entity.nickname;
  data['sex'] = entity.sex;
  data['headimgurl'] = entity.headimgurl;
  data['phone'] = entity.phone;
  return data;
}
