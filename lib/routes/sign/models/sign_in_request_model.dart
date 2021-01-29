import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:meta/meta.dart';

part 'sign_in_request_model.g.dart';

/// 登模型
@JsonSerializable(nullable: false)
class SignInRequestModel extends Equatable {
  /// 用户名
  String username;

  /// 密码
  String password;

  /// 登录方式(mobile)
  String loginType;

  /// 秘钥（RSA加密16位字符串）
  String key = '';

  /// 初始化
  SignInRequestModel({
    this.username,
    this.password,
    this.loginType = 'mobile',
    this.key = '',
  }) : super();

  /// 序列化
  Map<String, dynamic> toJson() => _$SignInRequestModelToJson(this);

  @override
  List<Object> get props => throw [username, password, loginType, key];
}
