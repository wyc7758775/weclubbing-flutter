import 'package:json_annotation/json_annotation.dart';

import 'package:weclubbing/commons/theme/theme.dart';

part 'theme_model.g.dart';

/// 主题模型
@JsonSerializable()
class ThemeModel {
  /// 构造
  ThemeModel({
    this.mode = CustomThemeMode.light,
    this.brightness = 1,
  }) : _customTheme = CustomTheme(mode: mode ?? CustomThemeMode.light);

  /// 主题模式
  CustomThemeMode? mode;

  /// 亮度
  double? brightness;

  /// 当前主题
  late CustomTheme _customTheme;

  /// 当前主题
  CustomTheme get customTheme => _customTheme;

  /// 序列化
  factory ThemeModel.fromJson(Map<String, dynamic> json) =>
      _$ThemeModelFromJson(json);

  /// 序列化
  Map<String, dynamic> toJson() => _$ThemeModelToJson(this);
}
