import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:flutter/material.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

/// 商品管理
@GetXRouteGetPage(name: GoodsManagePageKeys.goodsMange)
class GoodsManagePage extends GetView<dynamic> {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.red,
      title: Text('商品管理'.trim()),
    );
  }
}
