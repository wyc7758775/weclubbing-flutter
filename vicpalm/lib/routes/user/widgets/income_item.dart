import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 左对齐或者中心
enum DivAlign {
  ///
  left,

  ///
  center,
}

// TODO：重构预告，这部分的功能缺少一个外面的容器组件
/// 收益和分店管理部分的Item
class IncomeItem extends StatelessWidget {
  /// 构造初始化
  const IncomeItem(
      {Key? key,
      this.column = 3,
      this.contentText = '0.00',
      this.unitText,
      this.align = DivAlign.center,
      this.contansText = '类别文本',
      this.erthWidth = 0})
      : super(key: key);

  /// 列数 - 用以计算这个item的宽度
  final int column;

  /// 焦点内容
  final String contentText;

  /// 单位
  final String? unitText;

  /// 静态文本
  final String contansText;

  /// 左对齐还是有对齐
  final DivAlign align;

  /// 格外需要减去的宽度
  final double erthWidth;

  @override
  Widget build(BuildContext context) {
    final double size = MediaQuery.of(context).size.width;
    final double itemWidth = (size - 32) / column - erthWidth;
    return Container(
      width: itemWidth,
      color: Colors.white,
      child: Column(
        crossAxisAlignment: align == DivAlign.left
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: align == DivAlign.left
                ? MainAxisAlignment.start
                : MainAxisAlignment.center,
            children: [
              DSText(
                  data: contentText.trim(),
                  style: TextStyle(
                      color: DSColors.color_27292B,
                      fontSize: 20,
                      fontWeight: FontWeight.w500)),
              Container(
                margin: const EdgeInsets.only(left: 4),
                child: DSText(
                  data: unitText ?? '',
                  style: context.t11.color_27292b(context),
                ),
              )
            ],
          ),
          Container(
              margin: const EdgeInsets.only(top: 4),
              child: DSText(
                data: contansText.trim(),
                style: TextStyle(color: DSColors.color_858C96, fontSize: 13),
              ))
        ],
      ),
    );
  }
}
