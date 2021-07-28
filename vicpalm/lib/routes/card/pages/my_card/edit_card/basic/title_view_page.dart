import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/7/28 14:50
/// 说明: 基础组件-标题
class TitleView extends StatelessWidget {
  /// 构造函数
  TitleView({
    Key? key,
    this.text,
    this.padding = const EdgeInsets.only(
      top: 20,
      bottom: 10,
    ),
    this.onTap,
  }) : super(key: key);

  /// 标题
  final String? text;

  /// padding
  final EdgeInsetsGeometry? padding;

  /// 点击事件
  Function? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (onTap != null) {
          onTap!();
        }
      },
      child: Padding(
        padding: padding!,
        child: DSText(
          data: text,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
