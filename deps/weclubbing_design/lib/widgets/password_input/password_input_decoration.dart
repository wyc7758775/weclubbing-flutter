import 'package:flutter/material.dart';

import 'password_input_builder.dart';
import 'password_input_cursor.dart';
import 'password_input_mask.dart';
import 'password_input_util.dart';

part 'decorations/box_loose_decoration.dart';
part 'decorations/box_tight_decoration.dart';
part 'decorations/circle_decoration.dart';
part 'decorations/underline_decoration.dart';

/// 装饰类型
enum DSPasswordInputDecorationType {
  /// 线
  underline,

  /// 紧密边框
  boxTight,

  /// 分散边框
  boxLoose,

  /// 圆形
  circle,

  /// 自定义
  customized,
}

/// 间隔
class DSPasswordInputSupportSpace {
  /// 间隔
  double get getSpace => 0;

  /// 间隔集合
  List<double>? get getSpaces => const [];
}

/// 装饰
abstract class DSPasswordInputDecoration {
  /// 构造
  const DSPasswordInputDecoration({
    this.textStyle,
    this.mask,
    this.errorText,
    this.errorTextStyle,
    this.hintText,
    this.hintTextStyle,
    required this.colorBuilder,
    required this.backgroundColorBuilder,
  });

  /// 文字样式
  final TextStyle? textStyle;

  /// 隐藏字符样式
  final DSPasswordInputMask? mask;

  /// 错误文字
  final String? errorText;

  /// 错误文字样式
  final TextStyle? errorTextStyle;

  ///
  final String? hintText;

  ///
  final TextStyle? hintTextStyle;

  ///
  final DSPasswordInputColorBuilder colorBuilder;

  ///
  final DSPasswordInputColorBuilder backgroundColorBuilder;

  /// 装饰类型
  DSPasswordInputDecorationType get decorationType;

  /// 画图
  void draw(
    Canvas canvas,
    Size size,
    String text,
    int length,
    DSPasswordInputCursor? cursor,
  );

  /// 通知更改
  void notifyChange(String value);

  /// 复制
  DSPasswordInputDecoration copyWith({
    TextStyle? textStyle,
    DSPasswordInputMask? mask,
    String? errorText,
    TextStyle? errorTextStyle,
    String? hintText,
    TextStyle? hintTextStyle,
    DSPasswordInputColorBuilder? backgroundColorBuilder,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DSPasswordInputDecoration &&
          runtimeType == other.runtimeType &&
          textStyle == other.textStyle &&
          mask == other.mask &&
          errorText == other.errorText &&
          errorTextStyle == other.errorTextStyle &&
          hintText == other.hintText &&
          hintTextStyle == other.hintTextStyle &&
          backgroundColorBuilder == other.backgroundColorBuilder;

  @override
  int get hashCode =>
      textStyle.hashCode ^
      mask.hashCode ^
      errorText.hashCode ^
      errorTextStyle.hashCode ^
      hintText.hashCode ^
      hintTextStyle.hashCode ^
      backgroundColorBuilder.hashCode;

  @override
  String toString() {
    return 'DSPasswordInputDecoration{textStyle: $textStyle, mask: $mask, errorText: $errorText, errorTextStyle: $errorTextStyle, hintText: $hintText, hintTextStyle: $hintTextStyle, backgroundColorBuilder: $backgroundColorBuilder}';
  }
}
