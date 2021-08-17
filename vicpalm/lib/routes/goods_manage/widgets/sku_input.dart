import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/field/field_theme.dart';

// todo: 没有嵌入主题，没有相应的规范，只能等待设计出完之后再加入主题当中吧
/// sku输入框类型
enum SKUFieldType {
  /// 左建名右值
  leftRight,

  /// 上建名下值
  topBottom
}

/// sku输入框
// ignore: must_be_immutable
class SKUField extends StatefulWidget {
  ///
  SKUField(this.title,
      {Key? key,
      this.placeholdText = '',
      this.type = SKUFieldType.leftRight,
      this.laberText = ''})
      : super(key: key);

  /// 键名name
  String? title;

  /// placeholdText
  String? placeholdText;

  /// 类型
  SKUFieldType? type;

  /// laberText 输入框下面的文本 包含零售价当前收益的情况和参考价的字条介绍
  String? laberText;
  @override
  _SKUFieldState createState() => _SKUFieldState();
}

class _SKUFieldState extends State<SKUField> {
  @override
  Widget build(BuildContext context) {
    final fieldThemeData = DSFieldTheme.of(context);

    return Container();
  }
}
