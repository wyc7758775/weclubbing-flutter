import 'package:json_annotation/json_annotation.dart';

part 'example_model.g.dart';

/// 登模型
@JsonSerializable(nullable: false)
class ExampleModel {
  /// 名称
  final String name;

  /// 路由名称
  final String routeName;

  /// 初始化
  const ExampleModel(
    this.name,
    this.routeName,
  );

  /// 序列化
  Map<String, dynamic> toJson() => _$ExampleModelToJson(this);
}
