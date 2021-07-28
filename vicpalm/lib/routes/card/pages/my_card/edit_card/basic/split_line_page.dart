import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/7/28 15:10
/// 说明: 分割线
class SplitLinePage extends StatelessWidget {
  /// 构造函数
  const SplitLinePage({
    Key? key,
    this.height = 10,
  }) : super(key: key);

  /// 高度
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: height,
      color: Colors.grey.withOpacity(0.3),
    );
  }
}
