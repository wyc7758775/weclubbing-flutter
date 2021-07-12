import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class SignInResponseData with JsonConvert<SignInResponseData> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? name;
  String? sex;
  String? phone;
  String? headimg;
  String? email;
  int? birthday;
  String? username;
  String? credentials;
  String? creatorId;
  String? sno;
  String? nickname;
  String? salt;
  String? token;
  String? refreshToken;
  String? safety;
  bool? disable;
  bool? enable;
  String? principalId;
  String? mobile;
  bool? locked;
  String? principal;
  String? nameWithNicknameWithPhone;
  String? nameWithPhone;
  String? nameWithNickname;
}
