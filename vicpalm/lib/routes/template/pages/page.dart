import 'package:flutter/material.dart';

// import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

// import 'package:com_weclubbing_vicpalm/routes/template/bindings/bindings.dart';
// import 'package:com_weclubbing_vicpalm/routes/template/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/template/controllers/controller.dart';

// export 'package:com_weclubbing_vicpalm/routes/template/bindings/bindings.dart';
// export 'package:com_weclubbing_vicpalm/routes/template/constants/page_keys.dart';

/// 界面
// @GetXRouteGetPage(name: TemplatePageKeys.template, binding: TemplateBinding)
class TemplatePage extends GetView<TemplateController> {
  /// 控制器
  // final _controller = Get.find<TemplateController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('template'.tr),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text('template'.tr),
          ],
        ),
      ),
    );
  }
}
