import 'package:flutter/material.dart';

// import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:weclubbing/commons/get_x/get_x.dart';

// import 'package:weclubbing/routes/template/bindings/bindings.dart';
// import 'package:weclubbing/routes/template/constants/page_keys.dart';
import 'package:weclubbing/routes/template/controllers/template_controller.dart';

/// 界面
// @GetXRouteGetPage(name: TemplatePageKeys.template, binding: TemplateBinding)
class TemplatePage extends GetView<TemplateController> {
  /// 控制器
  // final _controller = Get.find<TemplateController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('template'.tr!),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text('template'.tr!),
          ],
        ),
      ),
    );
  }
}
