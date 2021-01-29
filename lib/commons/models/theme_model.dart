import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:meta/meta.dart';

part 'theme_model.g.dart';

/// 主题模型，序列化
@JsonSerializable()
class ThemeModel extends Equatable {
  /// 初始化
  const ThemeModel({
    @required this.mode,
    this.brightness,
  });

  /// 主题
  final ThemeMode mode;

  /// 亮度
  final double brightness;

  /// 序列化
  factory ThemeModel.fromJson(Map<String, dynamic> json) =>
      _$ThemeModelFromJson(json);

  /// 序列化
  Map<String, dynamic> toJson() => _$ThemeModelToJson(this);

  @override
  List<Object> get props => [mode, brightness];
}
