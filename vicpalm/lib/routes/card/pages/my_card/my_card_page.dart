import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/my_card_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/my_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/card_item_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/live_item_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/staggered_item_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';

import 'package:get/get.dart' as getx;
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

/// 我的直播-item
@GetXRouteGetPage(name: CardPageKeys.myCard, binding: MyCardBinding)
class MyCartPage extends GetView<MyCardController> {
  /// 宽度
  final width = MediaQuery.of(getx.Get.context!).size.width;

  /// 高度
  final height = MediaQuery.of(getx.Get.context!).size.height;

  /// 获取直播列表
  Widget _getLiveBroadcastList() {
    return Container(
      height: 105,
      margin: const EdgeInsets.symmetric(
        vertical: 12,
        horizontal: 16,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListView.builder(
        itemCount: 20,
        scrollDirection: Axis.horizontal,
        itemBuilder: (BuildContext context, int index) {
          return const Padding(
            padding: EdgeInsets.all(8.0),
            child: LiveItemPage(),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      body: Column(
        children: const [
          // _getLiveBroadcastList(),
          CardItemPage(),
        ],
      ),
    );
  }
}
