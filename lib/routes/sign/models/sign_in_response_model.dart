import 'package:json_annotation/json_annotation.dart';

part 'sign_in_response_model.g.dart';

/// 登录请求结果
@JsonSerializable()
class SignInResponseModel {
  /// 是否成功
  bool result;

  /// 是否成功代码
  String? resultCode;

  /// 提示消息
  String? message;

  /// 数据
  SignInModel? data;

  /// 初始化
  SignInResponseModel({
    this.result = false,
    this.resultCode,
    this.message,
    this.data,
  });

  /// 序列化
  factory SignInResponseModel.fromJson(Map<String, dynamic>? json) =>
      json != null
          ? _$SignInResponseModelFromJson(json)
          : SignInResponseModel();

  /// 序列化
  Map<String, dynamic> toJson() => _$SignInResponseModelToJson(this);
}

/// 登录请求数据
@JsonSerializable()
class SignInModel {
  ///
  String? id;

  ///
  num? createdTime;

  ///
  num? modifiedTime;

  ///
  num? status;

  ///
  String? name;

  ///
  String? sex;

  ///
  String? phone;

  ///
  String? headimg;

  ///
  dynamic? email;

  ///
  num? birthday;

  ///
  String? username;

  ///
  String? credentials;

  ///
  dynamic? creatorId;

  ///
  String? sno;

  ///
  String? nickname;

  ///
  String? salt;

  ///
  dynamic? token;

  ///
  dynamic? refreshToken;

  ///
  bool? enable;

  ///
  bool? disable;

  ///
  String? principalId;

  ///
  String? mobile;

  ///
  bool? locked;

  ///
  String? principal;

  ///
  String? nameWithPhone;

  ///
  String? nameWithNickname;

  ///
  String? nameWithNicknameWithPhone;

  /// 初始化
  SignInModel(
      {this.id,
      this.createdTime,
      this.modifiedTime,
      this.status,
      this.name,
      this.sex,
      this.phone,
      this.headimg,
      this.email,
      this.birthday,
      this.username,
      this.credentials,
      this.creatorId,
      this.sno,
      this.nickname,
      this.salt,
      this.token,
      this.refreshToken,
      this.enable,
      this.disable,
      this.principalId,
      this.mobile,
      this.locked,
      this.principal,
      this.nameWithPhone,
      this.nameWithNickname,
      this.nameWithNicknameWithPhone});

  /// 序列化
  factory SignInModel.fromJson(Map<String, dynamic>? json) =>
      json != null ? _$SignInModelFromJson(json) : SignInModel();

  /// 序列化
  Map<String, dynamic> toJson() => _$SignInModelToJson(this);
}
