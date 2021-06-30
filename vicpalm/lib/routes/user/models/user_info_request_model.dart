import 'package:json_annotation/json_annotation.dart';

part 'user_info_request_model.g.dart';

/// 用户详情请求参数
@JsonSerializable()
class UserInfoRequestModel {
  /// 用户 id
  final String? userId;

  /// 初始化
  UserInfoRequestModel(this.userId);

  /// 序列化
  factory UserInfoRequestModel.fromJson(Map<String, dynamic>? json) =>
      json != null
          ? _$UserInfoRequestModelFromJson(json)
          : UserInfoRequestModel(null);

  /// 序列化
  Map<String, dynamic> toJson() => _$UserInfoRequestModelToJson(this);
}
