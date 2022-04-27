import 'package:flutter/cupertino.dart';

/// 卡片控制器
class InfiniteCardController {
  /// 初始化数据
  InfiniteCardController({
    required this.itemBuilder,
    this.itemCount = 2,
  });

  ///
  final int itemCount;

  ///
  final List<Widget> Function() itemBuilder;
}
