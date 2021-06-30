import 'package:json_annotation/json_annotation.dart';

part 'sign_in_request_model.g.dart';

/// 登录请求模型
@JsonSerializable()
class SignInRequestModel {
  /// 用户名
  String username;

  /// 密码
  String password;

  /// 登录方式(mobile)
  String loginType;

  /// 秘钥（RSA加密16位字符串）
  String key;

  /// 初始化
  SignInRequestModel({
    required this.username,
    required this.password,
    this.loginType = 'mobile',
    this.key = '',
  });

  /// 序列化
  Map<String, dynamic> toJson() => _$SignInRequestModelToJson(this);
}
