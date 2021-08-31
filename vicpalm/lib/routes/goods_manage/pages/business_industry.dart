import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/business_industry_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/business_industry_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

/// 经营行业
@GetXRouteGetPage(
    name: GoodsManagePageKeys.businessIndustry,
    binding: BusinessIndustryBinding)
class BusinessIndustry extends GetView<BusinessIndustryController> {
  ///
  const BusinessIndustry({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        body: Container(
      child: Row(
        children: [
          Expanded(child: getMainLevel()),
          const SizedBox(
            width: 12,
          ),
          Expanded(child: getSecondLevel()),
        ],
      ),
    ));
  }

  Widget getMainLevel() {
    return ListView.builder(
      itemCount: 30,
      itemBuilder: (BuildContext context, int index) {
        return getMainItem(index);
      },
    );
  }

  Widget getMainItem(int index) {
    return Obx(() {
      return Container(
        color: DSColors.color_E5,
      );
    });
  }

  Widget getSecondLevel() {
    return Container();
  }
}
