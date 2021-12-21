import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/home/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/html_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/controllers/settle_in_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

@GetXRouteGetPage(
    name: SettlePageKeys.settleInExample, middlewares: [MustSignIn])

/// 入驻信息填写引导
class SettleInExample extends StatelessWidget {
  /// 构造
  SettleInExample({Key? key}) : super(key: key);

  /// 初始化控制器
  final controller = Get.find<SettleInController>();

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        showAppBar: false,
        backgroundColor: context.color_f8f8f8,
        body: Column(
          children: [
            Container(
              height: 80,
              color: context.color_2e6dff,
              padding: const EdgeInsets.only(top: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  DSTouchable(
                      onPress: () {
                        Get.back<dynamic>();
                      },
                      child: Row(
                        children: [
                          const SizedBox(width: 12),
                          Icon(
                            Icons.arrow_back_ios,
                            color: context.color_white,
                          ),
                        ],
                      )),
                  Row(
                    children: [
                      const SizedBox(width: 24),
                      Text(
                        '入驻资料',
                        style: context.t17.copyWith(color: context.color_white),
                      ),
                    ],
                  ),
                  DSTouchable(
                      onPress: () {
                        Get.toNamed<dynamic>(SettlePageKeys.settleInWebView,
                            parameters: {
                              "url": SettleHtmlKeys.auditStandard,
                              "title": "审核标准"
                            });
                      },
                      child: Row(
                        children: [
                          Text(
                            '审核标准',
                            style: context.t12
                                .copyWith(color: context.color_white),
                          ),
                          const SizedBox(width: 12),
                        ],
                      )),
                ],
              ),
            ),
            Expanded(
              child: Stack(
                children: [
                  SingleChildScrollView(
                      child: DSImage.asset(
                          "assets/images/settlein/checkinProcess.png")),
                  Column(
                    children: [
                      const Expanded(child: SizedBox()),
                      Container(
                        padding: const EdgeInsets.only(right: 16, left: 16),
                        child: Row(
                          children: [
                            DSButton(
                              text: "已准备好材料，下一步",
                              type: DSButtonType.primary,
                              size: DSButtonSize.medium,
                              padding: const EdgeInsets.only(
                                  top: 12, bottom: 12, right: 16, left: 16),
                              onPress: () {
                                Get.toNamed<dynamic>(
                                    SettlePageKeys.settleInInfo,
                                    parameters: {});
                              },
                            ),
                            const Expanded(child: SizedBox()),
                            DSButton(
                              padding: const EdgeInsets.only(
                                  top: 12, bottom: 12, right: 16, left: 16),
                              text: "暂未准备，直接进入工作台",
                              type: DSButtonType.primary,
                              onPress: () {
                                //Get.back<dynamic>();
                                Get.until((route) {
                                  return Get.currentRoute == HomePageKeys.home;
                                });
                              },
                            )
                          ],
                        ),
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
