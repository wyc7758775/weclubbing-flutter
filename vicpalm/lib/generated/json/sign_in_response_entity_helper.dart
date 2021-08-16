import 'package:com_weclubbing_vicpalm/routes/sign/models/sign_in_response_entity.dart';

signInResponseDataFromJson(SignInResponseData data, Map<String, dynamic> json) {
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
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['sex'] != null) {
    data.sex = json['sex'].toString();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['headimg'] != null) {
    data.headimg = json['headimg'].toString();
  }
  if (json['email'] != null) {
    data.email = json['email'].toString();
  }
  if (json['birthday'] != null) {
    data.birthday = json['birthday'] is String
        ? int.tryParse(json['birthday'])
        : json['birthday'].toInt();
  }
  if (json['username'] != null) {
    data.username = json['username'].toString();
  }
  if (json['credentials'] != null) {
    data.credentials = json['credentials'].toString();
  }
  if (json['creatorId'] != null) {
    data.creatorId = json['creatorId'].toString();
  }
  if (json['sno'] != null) {
    data.sno = json['sno'].toString();
  }
  if (json['nickname'] != null) {
    data.nickname = json['nickname'].toString();
  }
  if (json['salt'] != null) {
    data.salt = json['salt'].toString();
  }
  if (json['token'] != null) {
    data.token = json['token'].toString();
  }
  if (json['refreshToken'] != null) {
    data.refreshToken = json['refreshToken'].toString();
  }
  if (json['safety'] != null) {
    data.safety = json['safety'].toString();
  }
  if (json['disable'] != null) {
    data.disable = json['disable'];
  }
  if (json['enable'] != null) {
    data.enable = json['enable'];
  }
  if (json['principalId'] != null) {
    data.principalId = json['principalId'].toString();
  }
  if (json['mobile'] != null) {
    data.mobile = json['mobile'].toString();
  }
  if (json['locked'] != null) {
    data.locked = json['locked'];
  }
  if (json['principal'] != null) {
    data.principal = json['principal'].toString();
  }
  if (json['nameWithNicknameWithPhone'] != null) {
    data.nameWithNicknameWithPhone =
        json['nameWithNicknameWithPhone'].toString();
  }
  if (json['nameWithPhone'] != null) {
    data.nameWithPhone = json['nameWithPhone'].toString();
  }
  if (json['nameWithNickname'] != null) {
    data.nameWithNickname = json['nameWithNickname'].toString();
  }
  return data;
}

Map<String, dynamic> signInResponseDataToJson(SignInResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['name'] = entity.name;
  data['sex'] = entity.sex;
  data['phone'] = entity.phone;
  data['headimg'] = entity.headimg;
  data['email'] = entity.email;
  data['birthday'] = entity.birthday;
  data['username'] = entity.username;
  data['credentials'] = entity.credentials;
  data['creatorId'] = entity.creatorId;
  data['sno'] = entity.sno;
  data['nickname'] = entity.nickname;
  data['salt'] = entity.salt;
  data['token'] = entity.token;
  data['refreshToken'] = entity.refreshToken;
  data['safety'] = entity.safety;
  data['disable'] = entity.disable;
  data['enable'] = entity.enable;
  data['principalId'] = entity.principalId;
  data['mobile'] = entity.mobile;
  data['locked'] = entity.locked;
  data['principal'] = entity.principal;
  data['nameWithNicknameWithPhone'] = entity.nameWithNicknameWithPhone;
  data['nameWithPhone'] = entity.nameWithPhone;
  data['nameWithNickname'] = entity.nameWithNickname;
  return data;
}
