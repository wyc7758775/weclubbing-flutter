// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_in_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SignInResponseModel _$SignInResponseModelFromJson(Map<String, dynamic> json) {
  return SignInResponseModel(
    result: json['result'] as bool,
    resultCode: json['resultCode'] as String?,
    message: json['message'] as String?,
    data: json['data'] == null
        ? null
        : SignInModel.fromJson(json['data'] as Map<String, dynamic>?),
  );
}

Map<String, dynamic> _$SignInResponseModelToJson(
        SignInResponseModel instance) =>
    <String, dynamic>{
      'result': instance.result,
      'resultCode': instance.resultCode,
      'message': instance.message,
      'data': instance.data,
    };

SignInModel _$SignInModelFromJson(Map<String, dynamic> json) {
  return SignInModel(
    id: json['id'] as String?,
    createdTime: json['createdTime'] as num?,
    modifiedTime: json['modifiedTime'] as num?,
    status: json['status'] as num?,
    name: json['name'] as String?,
    sex: json['sex'] as String?,
    phone: json['phone'] as String?,
    headimg: json['headimg'] as String?,
    email: json['email'],
    birthday: json['birthday'] as num?,
    username: json['username'] as String?,
    credentials: json['credentials'] as String?,
    creatorId: json['creatorId'],
    sno: json['sno'] as String?,
    nickname: json['nickname'] as String?,
    salt: json['salt'] as String?,
    token: json['token'],
    refreshToken: json['refreshToken'],
    enable: json['enable'] as bool?,
    disable: json['disable'] as bool?,
    principalId: json['principalId'] as String?,
    mobile: json['mobile'] as String?,
    locked: json['locked'] as bool?,
    principal: json['principal'] as String?,
    nameWithPhone: json['nameWithPhone'] as String?,
    nameWithNickname: json['nameWithNickname'] as String?,
    nameWithNicknameWithPhone: json['nameWithNicknameWithPhone'] as String?,
  );
}

Map<String, dynamic> _$SignInModelToJson(SignInModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'createdTime': instance.createdTime,
      'modifiedTime': instance.modifiedTime,
      'status': instance.status,
      'name': instance.name,
      'sex': instance.sex,
      'phone': instance.phone,
      'headimg': instance.headimg,
      'email': instance.email,
      'birthday': instance.birthday,
      'username': instance.username,
      'credentials': instance.credentials,
      'creatorId': instance.creatorId,
      'sno': instance.sno,
      'nickname': instance.nickname,
      'salt': instance.salt,
      'token': instance.token,
      'refreshToken': instance.refreshToken,
      'enable': instance.enable,
      'disable': instance.disable,
      'principalId': instance.principalId,
      'mobile': instance.mobile,
      'locked': instance.locked,
      'principal': instance.principal,
      'nameWithPhone': instance.nameWithPhone,
      'nameWithNickname': instance.nameWithNickname,
      'nameWithNicknameWithPhone': instance.nameWithNicknameWithPhone,
    };
