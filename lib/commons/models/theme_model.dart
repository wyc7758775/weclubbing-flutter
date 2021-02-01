import 'package:json_annotation/json_annotation.dart';

import 'package:weclubbing/commons/theme/theme.dart';

part 'theme_model.g.dart';

/// 主题模型，序列化
@JsonSerializable()
class ThemeModel {
  /// 主题模型
  AppThemeMode mode;

  /// 亮度
  double brightness;

  /// 初始化
  ThemeModel({
    this.mode = AppThemeMode.system,
    this.brightness = 1,
  }) {
    _appTheme = AppTheme(mode: mode);
  }

  /// 主题
  AppTheme _appTheme;

  /// 主题
  AppTheme get appTheme => _appTheme;

  /// 序列化
  factory ThemeModel.fromJson(Map<String, dynamic> json) =>
      _$ThemeModelFromJson(json);

  /// 序列化
  Map<String, dynamic> toJson() => _$ThemeModelToJson(this);
}
