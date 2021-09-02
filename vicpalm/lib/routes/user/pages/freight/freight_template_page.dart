import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/freight_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/freight_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/pages/freight/widgets/city_heck_box.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

@GetXRouteGetPage(
    name: UserPageKeys.freightFemplatePage, binding: FreightBinding)

///运费模板页
class FreightTemplatePage extends GetView<FreightController> {
  ///
  bool val = true;
  @override
  Widget build(BuildContext context) {
    return PageWidget(
      title: Text("yfmb"),
      body: Container(
          width: 500,
          height: 500,
          margin: const EdgeInsets.all(12),
          child: Row(
            children: [
              DSCityCheckBox(
                title: 'aa',
                value: val,
                onChanged: (value) async {
                  val = value ?? true;
                  print(value);
                  await controller.getCityList();
                  print(controller.cityList.length);
                },
              ),
              Expanded(
                child: Container(),
              ),
              DSTouchable(
                  onPress: () {
                    Get.toNamed<dynamic>(
                      UserPageKeys.editTemplatePage,
                      arguments: {"name": "新增运费模板"},
                    );
                  },
                  child: Container(
                    width: 40,
                    height: 40,
                    color: DSColors.blue,
                  ))
            ],
          )),
    );
  }
}
