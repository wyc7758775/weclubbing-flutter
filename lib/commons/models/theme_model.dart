import 'package:json_annotation/json_annotation.dart';

import 'package:weclubbing/commons/theme/theme.dart';

part 'theme_model.g.dart';

/// 主题模型，序列化
@JsonSerializable()
class ThemeModel {
  /// 主题模型
  CustomThemeMode? mode;

  /// 亮度
  double? brightness;

  /// 初始化
  ThemeModel({
    this.mode = CustomThemeMode.system,
    this.brightness = 1,
  }) {
    _customTheme = CustomTheme(mode: mode ?? CustomThemeMode.system);
  }

  /// 主题
  late CustomTheme _customTheme;

  /// 主题
  CustomTheme get customTheme => _customTheme;

  /// 序列化
  factory ThemeModel.fromJson(Map<String, dynamic> json) =>
      _$ThemeModelFromJson(json);

  /// 序列化
  Map<String, dynamic> toJson() => _$ThemeModelToJson(this);
}
