import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/bindings/goods_source_square_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/goods_source_square_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/goods/bindings/goods_source_square_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';

/// 货源分类
@GetXRouteGetPage(
    name: GoodsPageKeys.goodsSourceTagTree, binding: GoodsSourceSquareBinding)
class GoodsSourceTagTree extends GetView<GoodsSourceSquareController> {
  ///
  const GoodsSourceTagTree({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: "企业分类选择",
        backgroundColor: DSColors.white,
        body: Container(
          padding: const EdgeInsets.all(25),
          child: GridView.builder(
            itemCount: controller.tabList.length - 1,
            itemBuilder: (BuildContext context, int index) {
              return DSTouchable(
                onPress: () {
                  controller.tabIndex = index + 1;
                  Get.back<dynamic>(result: index + 1);
                },
                child: Column(
                  children: [
                    if (controller.tabList[index + 1].icon != null)
                      DSImage.network(
                        controller.tabList[index + 1].icon!,
                        fit: BoxFit.fitWidth,
                        width: 45,
                        height: 45,
                      ),
                    const SizedBox(
                      height: 4,
                    ),
                    Text(
                      controller.tabList[index + 1].name ?? '',
                      maxLines: 1,
                      style: TextStyle(fontSize: 12, color: DSColors.black3),
                    )
                  ],
                ),
              );
            },
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 40,
              mainAxisSpacing: 25,
              childAspectRatio: 0.7,
            ),
          ),
        ));
  }
}
