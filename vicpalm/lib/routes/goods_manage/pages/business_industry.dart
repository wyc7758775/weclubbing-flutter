import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/business_industry_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/business_industry_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 经营行业
@GetXRouteGetPage(
    name: GoodsManagePageKeys.businessIndustry,
    binding: BusinessIndustryBinding)
class BusinessIndustry extends GetView<BusinessIndustryController> {
  ///
  BusinessIndustry({Key? key}) : super(key: key);

  /// 一级高度
  final mainHeight = 45.0;

  /// 二级标题
  final titleHeight = 35.0;

  /// 二级高度
  final secondHeight = 40.0;

  /// 二级宽
  double secondWidth = 0.0;

  /// 二级间距
  final secondSpacing = 6.0;

  /// 一级控制器
  final mainScrollController = ScrollController();

  /// 二级控制器
  final secondScrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    if (secondWidth == 0) {
      secondWidth = (MediaQuery.of(context).size.width - 28) / 3 * 2;
    }
    return PageWidget(
        backgroundColor: DSColors.white,
        titleLabel: "经营行业",
        titleStyle: TextStyle(fontSize: 16, color: DSColors.black),
        leadingColor: DSColors.black,
        body: Row(
          children: [
            Expanded(child: getMainLevel()),
            const SizedBox(width: 14),
            Expanded(flex: 2, child: getSecondLevel()),
            const SizedBox(width: 14),
          ],
        ));
  }

  ///
  Widget getMainLevel() {
    return Obx(() {
      return ListView.builder(
        controller: mainScrollController,
        itemCount: 30,
        itemBuilder: (BuildContext context, int index) {
          return getMainItem(index);
        },
      );
    });
  }

  ///
  Widget getMainItem(int index) {
    return Obx(() {
      return Container(
        height: mainHeight,
        decoration: BoxDecoration(
          color: controller.mainLevelIndex.value == index
              ? DSColors.white
              : DSColors.color_E5,
          border: Border(bottom: BorderSide(color: DSColors.white)),
        ),
      );
    });
  }

  ///
  Widget getSecondLevel() {
    return Obx(() {
      return ListView.builder(
        controller: secondScrollController,
        itemCount: controller.dataList.length,
        itemBuilder: (BuildContext context, int index) {
          return getSecondItem(index);
        },
      );
    });
  }

  Widget getSecondItem(int index) {
    return Obx(() {
      final item = controller.dataList[index];
      return Container(
        decoration: BoxDecoration(
          color: DSColors.white,
          border: Border(bottom: BorderSide(color: DSColors.color_E5)),
        ),
        child: Column(
          children: [
            SizedBox(
              height: titleHeight,
              child: Row(
                children: [
                  Image.network(
                    item.icon ?? "",
                    width: 20,
                    height: 20,
                    fit: BoxFit.cover,
                  ),
                  const SizedBox(
                    width: 4,
                  ),
                  DSText(
                    data: item.name ?? "",
                    style: TextStyle(color: DSColors.black3, fontSize: 12),
                  ),
                ],
              ),
            ),
            Wrap(
              spacing: secondSpacing,
              runSpacing: secondSpacing,
              children: (item.subs ?? []).asMap().keys.map((int i) {
                final tag = item.subs![i];
                return Container(
                  height: secondHeight,
                  width: secondWidth,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: DSColors.color_E5,
                  ),
                  child: Row(
                    children: [
                      DSText(
                        data: tag.name,
                        style: TextStyle(color: DSColors.black3, fontSize: 12),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      );
    });
  }
}
