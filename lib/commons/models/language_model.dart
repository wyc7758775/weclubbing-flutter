import 'package:flutter/cupertino.dart';
import 'package:json_annotation/json_annotation.dart';

part 'language_model.g.dart';

/// 语言模型
@JsonSerializable()
class LanguageModel {
  /// 构造
  const LanguageModel({
    this.languageCode,
    this.scriptCode,
    this.countryCode,
    this.locale,
  });

  /// 语言 locale 对象
  final String? locale;

  /// 语言种类
  final String? languageCode;

  /// 脚本代码
  final String? scriptCode;

  /// 国家代码
  final String? countryCode;

  /// 转换为 Locale 对象
  Locale toLocale() => Locale(languageCode!, countryCode);

  /// 序列化
  factory LanguageModel.fromJson(Map<String, dynamic> json) =>
      _$LanguageModelFromJson(json);

  /// 序列化
  Map<String, dynamic> toJson() => _$LanguageModelToJson(this);
}
