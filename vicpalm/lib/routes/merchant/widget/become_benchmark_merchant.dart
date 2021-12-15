import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/bindings/benchmark_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/benchmark_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/merchant/bindings/benchmark_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';

@GetXRouteGetPage(
  name: CompanyPageKeys.becomeBenchmarkMerchant,
  binding: BenchmarkBindings,
)

/// 成为标杆商家
class BecomeBenchmarkMerchant extends StatelessWidget {
  ///
  BecomeBenchmarkMerchant({Key? key}) : super(key: key);

  ///
  final controller = Get.find<BenchmarkController>();

  @override
  Widget build(BuildContext context) {
    //通过屏幕宽度计算图片高度
    double width = MediaQuery.of(context).size.width;
    // 610 250图片比例
    double height = width * 610 / 250;

    return PageWidget(
      showAppBar: false,
      body: SingleChildScrollView(
        primary: false,
        child: Stack(
          children: [
            DSImage.asset(
              "assets/images/mainhome/recommend_merchant_example1.png",
            ),
            Positioned(
              top: 40,
              left: 12,
              child: DSTouchable(
                onPress: () {
                  Get.back<dynamic>();
                },
                child: SizedBox(
                    width: 50,
                    height: 50,
                    child: Icon(Icons.arrow_back_ios, color: DSColors.white)),
              ),
            ),
            // 第一步 205  第二步 475    图高度 610
            Positioned(
              // 企业续费按钮在图片的高度
              top: (205 / 610) * height,
              right: 36.0,
              child: DSTouchable(
                onPress: () {
                  controller.btText.value == "去入驻/升级"
                      ? Get.toNamed<dynamic>(SettlePageKeys.settleIn)
                      : Get.toNamed<dynamic>(SettlePageKeys.settleInUpgrade);
                },
                child: Container(
                  padding: const EdgeInsets.fromLTRB(6.0, 4.0, 6.0, 3.0),
                  decoration: BoxDecoration(
                    color: DSColors.main_color_blue,
                    borderRadius: BorderRadius.circular(24.0),
                  ),
                  child: Obx(() => Text(controller.btText.value,
                      style: context.t14.color_white(context))),
                ),
              ),
            ),
            Positioned(
              // 企业续费按钮在图片的高度
              top: (475 / 610) * height,
              right: 36.0,
              child: DSTouchable(
                onPress: () {
                  // 抄的测试服跳转
                  Get.toNamed<dynamic>(GoodsPageKeys.goodsDetailsPage,
                      parameters: {"code": '2035727062074107798'});
                },
                child: Container(
                  padding: const EdgeInsets.fromLTRB(6.0, 4.0, 6.0, 3.0),
                  decoration: BoxDecoration(
                    color: DSColors.main_color_blue,
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: Text("去购买", style: context.t14.color_white(context)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
