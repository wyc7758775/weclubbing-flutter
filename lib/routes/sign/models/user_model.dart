// import 'package:equatable/equatable.dart';
// import 'package:json_annotation/json_annotation.dart';
// import 'package:meta/meta.dart';
//
// part 'sign_in_response_model.g.dart';
//
// /// 登录请求返回模型
// @JsonSerializable(nullable: true)
// class SignInResponseModel extends Equatable {
//   /// 初始化
//   const SignInResponseModel({
//     @required this.token,
//     this.errorMessage,
//   });
//
//   /// 登录请求返回 token
//   @JsonKey(name: 'token')
//   final String token;
//
//   /// 登录请求返回异常消息
//   @JsonKey(name: 'error_message')
//   final String errorMessage;
//
//   /// 是否登录
//   bool get isAuthenticated => token != null;
//
//   /// 序列化
//   factory SignInResponseModel.fromJson(Map<String, dynamic> json) =>
//       _$SignInResponseModelFromJson(json);
//
//   /// 序列化
//   Map<String, dynamic> toJson() => _$SignInResponseModelToJson(this);
//
//   @override
//   List<Object> get props => [token, errorMessage];
// }
