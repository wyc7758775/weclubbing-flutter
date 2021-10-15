import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/bindings/goods_source_details_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/goods_source_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/goods/bindings/goods_source_details_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';

@GetXRouteGetPage(
    name: GoodsPageKeys.goodsSourceGuide, binding: GoodsSourceDetailsBinding)

///货源广场引导页
class GoodsSourceGuide extends GetView<GoodsSourceDetailsController> {
  ///
  const GoodsSourceGuide({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      showAppBar: false,
      // marginOnly(bottom: 10),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Stack(children: <Widget>[
              Image.asset('assets/images/ground/plaza_example.png'),
              Positioned(
                left: 20,
                right: 20,
                bottom: 10,
                child: DSTouchable(
                  onPress: () {
                    Get.toNamed<dynamic>(UserPageKeys.learningFieldPage);
                  },
                  child: Image.asset(
                      'assets/images/ground/plaza_example_btn@2x.png'),
                ),
              ),
            ]),
          ),
          Positioned(
            top: 50,
            left: 20,
            child: ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(15)),
              child: DSTouchable(
                onPress: () {
                  Get.back<dynamic>();
                },
                child: Container(
                  height: 30,
                  width: 30,
                  color: const Color.fromARGB(100, 175, 175, 175),
                  padding: const EdgeInsets.only(left: 8),
                  child: DSIcon(
                    icon: Icons.arrow_back_ios,
                    size: 22,
                    color: DSColors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
