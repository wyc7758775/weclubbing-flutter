import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class SettingGetAuthenticationWechatInfoEntity
    with JsonConvert<SettingGetAuthenticationWechatInfoEntity> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  String? unionid;
  String? nickname;
  String? sex;
  String? headimgurl;
  String? phone;
}
