import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

/// create by 韦斌 on 2021/9/22 19:25
/// 说明: 临时名片
@GetXRouteGetPage(
  name: CardPageKeys.temporaryCard,
)
class TemporaryCard extends StatefulWidget {
  /// 构造函数
  const TemporaryCard({Key? key}) : super(key: key);

  @override
  _TemporaryCardState createState() => _TemporaryCardState();
}

class _TemporaryCardState extends State<TemporaryCard> {
  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "临时名片",
      body: Container(),
    );
  }
}
