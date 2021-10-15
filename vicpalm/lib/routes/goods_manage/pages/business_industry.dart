import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/business_industry_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/business_industry_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/business_industry_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';

/// 经营行业
@GetXRouteGetPage(
    name: GoodsManagePageKeys.businessIndustry,
    binding: BusinessIndustryBinding)
class BusinessIndustry extends StatefulWidget {
  ///
  const BusinessIndustry({Key? key}) : super(key: key);

  @override
  _BusinessIndustryState createState() => _BusinessIndustryState();
}

class _BusinessIndustryState extends State<BusinessIndustry> {
  final controller = Get.find<BusinessIndustryController>();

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

  /// 一屏显示一级数
  double maxMainCount = 0;

  /// 高度数组
  List<double> heightList = [];

  @override
  void initState() {
    super.initState();

    secondScrollController.addListener(() {
      final pixels = secondScrollController.position.pixels;

      int position = 0;
      for (int i = 0; i < heightList.length - 1; i++) {
        final min = heightList[i];
        final max = heightList[i + 1];

        if (pixels > min && pixels <= max) {
          position = i;
          break;
        }
      }
      if (position != controller.mainLevelIndex.value) {
        controller.mainLevelIndex(position);
        if (position < controller.dataList.length - maxMainCount) {
          mainScrollController.animateTo(
              mainHeight * controller.mainLevelIndex.value,
              duration: const Duration(microseconds: 300),
              curve: Curves.ease);
        } else {
          mainScrollController.animateTo(
              mainHeight * (controller.dataList.length - maxMainCount),
              duration: const Duration(microseconds: 300),
              curve: Curves.ease);
        }
      }
    });

    controller.getBusinessIndustry().then((value) {
      for (int i = 0; i < controller.dataList.length; i++) {
        heightList.add(calculationHeight(i));
      }
    });
  }

  /// 计算高度
  double calculationHeight(int index) {
    double result = 0;
    for (int i = 0; i < index; i++) {
      final item = controller.dataList[i];
      result += titleHeight; // 标题高
      result += (item.subs ?? []).length % 2 == 0
          ? (item.subs ?? []).length / 2 * (secondHeight + secondSpacing)
          : ((item.subs ?? []).length ~/ 2 + 1) *
              (secondHeight + secondSpacing); // 子组件高
    }

    return result;
  }

  @override
  Widget build(BuildContext context) {
    if (secondWidth == 0) {
      secondWidth =
          ((MediaQuery.of(context).size.width - 28 - 1) / 4 * 3 - 6) / 2;

      maxMainCount = (MediaQuery.of(context).size.height -
              kToolbarHeight -
              MediaQuery.of(context).padding.top -
              MediaQuery.of(context).padding.bottom) /
          mainHeight;
    }
    return PageWidget(
        backgroundColor: DSColors.white,
        titleLabel: "经营行业",
        body: Row(
          children: [
            Expanded(child: getMainLevel()),
            const SizedBox(width: 14),
            Expanded(flex: 3, child: getSecondLevel()),
            const SizedBox(width: 14),
          ],
        ));
  }

  ///
  Widget getMainLevel() {
    return Obx(() {
      return ListView.builder(
        controller: mainScrollController,
        itemCount: controller.dataList.length,
        itemBuilder: (BuildContext context, int index) {
          return DSTouchable(
              onPress: () {
                // controller.mainLevelIndex(index);
                secondScrollController.animateTo(heightList[index] + 1,
                    duration: const Duration(microseconds: 300),
                    curve: Curves.ease);
              },
              child: getMainItem(index));
        },
      );
    });
  }

  ///
  Widget getMainItem(int index) {
    return Obx(() {
      final item = controller.dataList[index];
      return Container(
        height: mainHeight,
        decoration: BoxDecoration(
          color: controller.mainLevelIndex.value == index
              ? DSColors.white
              : DSColors.color_F8,
          border: Border(bottom: BorderSide(color: DSColors.white)),
        ),
        child: Stack(
          alignment: Alignment.centerLeft,
          children: [
            Center(
              child: DSText(
                data: item.name,
              ),
            ),
            if (controller.mainLevelIndex.value == index)
              Positioned(
                  left: 0,
                  child: Container(
                    width: 4,
                    height: 20,
                    color: DSColors.primaryColor,
                  )),
          ],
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

  ///
  Widget getSecondItem(int index) {
    return Obx(() {
      final item = controller.dataList[index];
      return Container(
        padding: EdgeInsets.only(bottom: secondSpacing),
        decoration: BoxDecoration(
          color: DSColors.white,
          border: Border(bottom: BorderSide(color: DSColors.color_F5)),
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
            Row(
              children: [
                Expanded(
                  child: Wrap(
                    spacing: secondSpacing,
                    runSpacing: secondSpacing,
                    children: (item.subs ?? []).asMap().keys.map((int i) {
                      final tag = item.subs![i];
                      return DSTouchable(
                        onPress: () {
                          /// 点击回调
                          Get.back<dynamic>(result: tag);
                        },
                        child: Container(
                          height: secondHeight,
                          width: secondWidth,
                          padding: const EdgeInsets.only(left: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: DSColors.color_F8,
                          ),
                          child: Row(
                            children: [
                              DSText(
                                data: tag.name,
                                style: TextStyle(
                                    color: DSColors.black3, fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }
}
