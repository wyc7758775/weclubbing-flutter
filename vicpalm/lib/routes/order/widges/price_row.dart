import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 商品下面信息中的容器控件
class PriceRow extends StatelessWidget {
  ///
  PriceRow({Key? key, required this.name, required this.value, this.isShowUnit})
      : super(key: key);

  /// 左边 标题
  String name = '';

  ///  右边值
  String value = '';

  /// 是否现实默认的钱分号
  bool? isShowUnit = false;

  @override
  Widget build(BuildContext context) {
    final String data;
    if (isShowUnit != null) {
      data = value;
    } else {
      data = '-￥$value';
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        DSText(
          data: name,
          style: TextStyle(fontSize: 12, color: DSColors.black9),
        ),
        DSText(
          data: data,
          style: TextStyle(fontSize: 12, color: DSColors.black9),
        ),
      ],
    );
  }
}
