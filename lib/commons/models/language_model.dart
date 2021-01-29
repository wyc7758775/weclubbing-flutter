import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:meta/meta.dart';

part 'language_model.g.dart';

/// 语言模型
@JsonSerializable()
class LanguageModel extends Equatable {
  /// locale
  final String locale;

  /// 语言种类
  final String languageCode;

  ///
  final String scriptCode;

  /// 国家代码
  final String countryCode;

  /// 初始化
  const LanguageModel({
    @required this.languageCode,
    @required this.scriptCode,
    @required this.countryCode,
    @required this.locale,
  });

  /// 转换为 Locale
  Locale toLocale() => Locale(languageCode, countryCode);

  /// 序列化
  factory LanguageModel.fromJson(Map<String, dynamic> json) =>
      _$LanguageModelFromJson(json);

  /// 序列化
  Map<String, dynamic> toJson() => _$LanguageModelToJson(this);

  @override
  List<Object> get props => [
        locale,
        languageCode,
        scriptCode,
        countryCode,
      ];
}
