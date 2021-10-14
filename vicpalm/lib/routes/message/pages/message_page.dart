import 'package:flutter/material.dart';

// import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

// import 'package:com_weclubbing_vicpalm/routes/message/bindings/bindings.dart';
// import 'package:com_weclubbing_vicpalm/routes/message/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/message/controllers/message_controller.dart';

// export 'package:com_weclubbing_vicpalm/routes/message/bindings/bindings.dart';
// export 'package:com_weclubbing_vicpalm/routes/message/constants/page_keys.dart';

/// 界面
// @GetXRouteGetPage(name: MessagePageKeys.message, binding: MessageBinding)
class MessagePage extends GetView<MessageController> {
  /// 控制器
  // final _controller = Get.find<MessageController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('message'.tr),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text('message'.tr),
          ],
        ),
      ),
    );
  }
}
