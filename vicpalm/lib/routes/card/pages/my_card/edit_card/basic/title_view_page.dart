import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/7/28 14:50
/// 说明: 基础组件-标题
class TitleView extends StatelessWidget {
  /// 构造函数
  TitleView({
    Key? key,
    this.text,
    this.height = 44,
    this.padding,
    this.onTap,
  }) : super(key: key);

  /// 标题
  final String? text;

  /// 高
  final double height;

  /// padding
  final EdgeInsetsGeometry? padding;

  /// 点击事件
  Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: context.wbSize.copyWith(s2: height).s2,
        padding: padding,
        alignment: Alignment.centerLeft,
        // color: CardCommon.randomColor(),
        child: Text(
          text ?? '',
          style: context.t15.bold,
        ),
      ),
    );
  }
}
