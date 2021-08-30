import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/profit_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
@GetXRouteGetPage(name: UserPageKeys.freightFemplatePage, binding: ProfitBinding)
///运费模板页
class FreightTemplatePage extends GetView<ProfitController> {

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      title: Text("yfmb"),
      body:  Container(
      color: Colors.indigo,
      height: 10,
      width: 80,

    ),);
  }
}
