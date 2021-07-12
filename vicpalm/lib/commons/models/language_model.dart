import 'package:flutter/cupertino.dart';

/// 语言模型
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
  factory LanguageModel.fromJson(Map<String, dynamic> json) {
    return LanguageModel(
      languageCode: json['languageCode'] as String?,
      scriptCode: json['scriptCode'] as String?,
      countryCode: json['countryCode'] as String?,
      locale: json['locale'] as String?,
    );
  }

  /// 序列化
  Map<String, dynamic> toJson() => <String, dynamic>{
        'locale': locale,
        'languageCode': languageCode,
        'scriptCode': scriptCode,
        'countryCode': countryCode,
      };
}
