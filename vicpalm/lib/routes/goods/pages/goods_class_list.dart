import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/bindings/goods_recommend_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/goods_recommend_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

@GetXRouteGetPage(
    name: GoodsPageKeys.goodsClassList, binding: GoodsRecommendBinding)

/// 商品分类列表
class GoodsClassList extends GetView<GoodsRecommendController> {
  ///
  const GoodsClassList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        appBarColor: DSColors.white,
        leadingColor: DSColors.black,
        titleStyle: TextStyle(color: DSColors.black),
        body: Container(
          padding: const EdgeInsets.all(12),
          child: ListView.builder(
            itemCount: controller.tabList.length,
            itemBuilder: (BuildContext context, int index) {
              return DSTouchable(
                onPress: () {
                  Get.back(result: index);
                },
                child: Container(
                  height: 45,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: DSColors.white,
                    borderRadius: const BorderRadius.all(Radius.circular(8)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                          child: DSText(
                        data: "",
                        style: TextStyle(color: DSColors.black, fontSize: 14),
                      )),
                      DSText(
                        data: "",
                        style: TextStyle(fontSize: 12, color: DSColors.black9),
                      ),
                      const SizedBox(
                        width: 16,
                      ),
                      Icon(
                        Icons.keyboard_arrow_right,
                        size: 20,
                        color: DSColors.black6,
                      )
                    ],
                  ),
                ),
              );
            },
          ),
        ));
  }
}
