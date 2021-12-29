import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/bindings/settle_in_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/html_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/controllers/settle_in_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/settle_in/bindings/settle_in_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

@GetXRouteGetPage(
    name: SettlePageKeys.settleInTypeDetail,
    binding: SettleInBinding,
    middlewares: [MustSignIn])

/// 入驻页面详情
class SettleInTypeDetail extends StatelessWidget {
  /// 构造
  SettleInTypeDetail({Key? key}) : super(key: key);

  /// 初始化控制器
  final controller = Get.find<SettleInController>();

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        showAppBar: false,
        backgroundColor: context.color_f8f8f8,
        body: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  SingleChildScrollView(child: Obx(() {
                    final merchantType =
                        controller.chooseItem.merchantType ?? "";
                    if (merchantType != "") {
                      return DSImage.network(
                          "https://oss.vicpalm.com/static/weclubbing/checkin/img/" +
                              merchantType +
                              "/detail.png");
                    } else {
                      return const SizedBox();
                    }
                  })),
                  DSTouchable(
                      onPress: () {
                        Get.back<dynamic>();
                      },
                      child: Row(
                        children: [
                          const SizedBox(
                            width: 12,
                            height: 100,
                          ),
                          Icon(
                            Icons.arrow_back_ios,
                            color: context.color_black,
                          ),
                        ],
                      )),
                  Column(
                    children: [
                      const SizedBox(height: 150),
                      Row(
                        children: [
                          const Expanded(child: SizedBox()),
                          DSTouchable(onPress: () {
                            // Get.toNamed<dynamic>(SettlePageKeys.settleInSubmit,
                            //     parameters: {});
                            String url = SettleHtmlKeys.settleInServices;
                            final merchantType =
                                controller.chooseItem.merchantType ?? "";
                            if (merchantType != "") {
                              url = url + "?merchantType=" + merchantType;
                            }
                            Get.toNamed<dynamic>(SettlePageKeys.settleInWebView,
                                parameters: {"url": url, "title": "更多专享功能"});
                          }, child: Obx(() {
                            final merchantType =
                                controller.chooseItem.merchantType ?? "";
                            if (merchantType != "") {
                              return DSImage.network(
                                "https://oss.vicpalm.com/static/weclubbing/checkin/img/" +
                                    merchantType +
                                    "/more.png",
                                width: 32,
                              );
                            } else {
                              return const SizedBox();
                            }
                          }))
                        ],
                      ),
                      const Expanded(child: SizedBox()),
                    ],
                  ),
                  Column(
                    children: [
                      const Expanded(child: SizedBox()),
                      Container(
                        padding: const EdgeInsets.only(right: 16, left: 16),
                        child: DSTouchable(onPress: () {
                          //DSToast.show(text: '去入驻');
                          controller.chooseSettleIn(controller.touchItem);
                          controller.setSettleTitle();
                          Get.toNamed<dynamic>(SettlePageKeys.settleInSubmit,
                              parameters: {});
                        }, child: Obx(() {
                          final merchantType =
                              controller.chooseItem.merchantType ?? "";
                          if (merchantType != "") {
                            return DSImage.network(
                                "https://oss.vicpalm.com/static/weclubbing/checkin/img/" +
                                    merchantType +
                                    "/btn.png");
                          } else {
                            return const SizedBox();
                          }
                        })),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ));
  }
}
