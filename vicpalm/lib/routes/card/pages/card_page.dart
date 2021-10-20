import 'package:flutter/material.dart';

// import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

// import 'package:com_weclubbing_vicpalm/routes/card/bindings/bindings.dart';
// import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/card_controller.dart';

// export 'package:com_weclubbing_vicpalm/routes/card/bindings/bindings.dart';
// export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

/// 界面
// @GetXRouteGetPage(name: CardPageKeys.card, binding: CardBinding)
class CardPage extends GetView<CardController> {
  /// 控制器
  // final _controller = Get.find<CardController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('card'.tr),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text('card'.tr),
          ],
        ),
      ),
    );
  }
}
