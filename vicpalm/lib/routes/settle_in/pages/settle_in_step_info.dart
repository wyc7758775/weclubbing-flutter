import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/pages/third_party_pay_popups.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/bindings/step_info_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/html_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/controllers/settle_in_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/controllers/step_info_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/user_info_response_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/checkbox/checkbox.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
export 'package:com_weclubbing_vicpalm/routes/settle_in/bindings/step_info_binding.dart';

///支付状态
enum PayStatus {
  ///完成支付
  finish,

  ///正在支付
  being,

  ///等待支付
  wait,

  ///取消支付
  cancel,
}

@GetXRouteGetPage(
    name: SettlePageKeys.settleInStepInfo,
    binding: StepInfoBinding,
    middlewares: [MustSignIn])

/// 分布支付页面
class SettleInStepInfo extends StatefulWidget {
  ///
  const SettleInStepInfo({Key? key}) : super(key: key);

  @override
  _SettleInStepInfo createState() => _SettleInStepInfo();
}

///
class _SettleInStepInfo extends State<SettleInStepInfo> {
  final _userController = Get.find<UserController>();
  final _controller = Get.find<StepInfoController>();

  final stepList = <UserInfoResponseDataStepInfoStepList>[].obs;
  final stepType = <PayStatus>[].obs;

  ///初始化
  @override
  void initState() {
    super.initState();
    final userInfo = _userController.userInfo;
    if (userInfo.stepInfo != null) {
      final list = userInfo.stepInfo!.stepList ??
          <UserInfoResponseDataStepInfoStepList>[];
      if (list.isNotEmpty) {
        for (int i = 0; i < list.length; i++) {
          final item = list[i];
          stepList.add(item);
          if (item.status != null && item.step != null) {
            if (item.status == 1) {
              stepType.add(PayStatus.finish);
            } else if (item.status == -1) {
              if (userInfo.stepInfo!.stepIndex == item.step) {
                stepType.add(PayStatus.being);
              } else if (userInfo.stepInfo!.stepIndex == item.step) {
                stepType.add(PayStatus.wait);
              } else {
                stepType.add(PayStatus.wait);
              }
            } else {
              stepType.add(PayStatus.wait);
            }
          } else {
            stepType.add(PayStatus.wait);
          }
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      showAppBar: false,
      backgroundColor: context.color_ffffff,
      body: Stack(children: [
        Column(children: [
          Expanded(
            child: Stack(
              children: [
                DSImage.asset(
                    "assets/images/settlein/ultimate_pay_step_bg.png"),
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
                          color: context.color_ffffff,
                        ),
                      ],
                    )),
                Positioned(
                  right: 16,
                  child: DSTouchable(
                      onPress: () {
                        Get.back<dynamic>();
                      },
                      child: Row(
                        children: [
                          const SizedBox(
                            width: 12,
                            height: 100,
                          ),
                          DSImage.asset(
                            "assets/images/settlein/icon_service.png",
                            width: 18,
                            height: 18,
                          ),
                        ],
                      )),
                ),
                Positioned(
                    top: 106,
                    left: 16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text("请依次完成支付",
                                style:
                                    context.t16.normal.color_ffffff(context)),
                            const SizedBox(width: 8),
                            DSImage.asset(
                                "assets/images/settlein/online_pay_badge.png",
                                width: 58,
                                height: 16),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Text("如意外中断支付，可在该界面继续支付操作",
                                style:
                                    context.t12.normal.color_ffffff(context)),
                          ],
                        )
                      ],
                    )),
                Positioned(
                  top: 158,
                  child: Container(
                    width: 375,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                        color: context.color_white,
                        borderRadius: const BorderRadius.only(
                            topRight: Radius.circular(20),
                            topLeft: Radius.circular(20))),
                    child: Column(
                      children: [
                        payStepView(),
                        const SizedBox(height: 30),
                        const ThirdPartyPayPopups(),
                        const SizedBox(height: 30),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Container(
                              padding:
                                  const EdgeInsets.only(left: 12, right: 12),
                              child: DSButton(
                                size: DSButtonSize.large,
                                type: DSButtonType.primary,
                                mainAxisSize: MainAxisSize.max,
                                text: '继续支付',
                                onPress: () {},
                              ),
                            )
                          ],
                        ),
                        const SizedBox(height: 16),
                        DSTouchable(
                          onPress: () {
                            Get.toNamed<dynamic>(SettlePageKeys.settleInWebView,
                                parameters: {
                                  "url": SettleHtmlKeys.paymentExplain,
                                  "title": "支付途径详细说明"
                                });
                          },
                          child: Text("《支付途径详细说明》",
                              style: context.t12.color_primary(context)),
                        ),
                        const SizedBox(height: 16),
                        Obx(() {
                          final canCancel =
                              _controller.stepInfo.feePay != null &&
                                  _controller.stepInfo.feePay == 0;
                          if (canCancel) {
                            return DSTouchable(
                              onPress: () {
                                DSDialog.show(
                                    titleText: "提示",
                                    messageText: "是否取消支付",
                                    onConfirm: () {
                                      /// 直接调起支付
                                      _controller.cancelOrder();
                                    });
                              },
                              child: Text("取消支付", style: context.t12.light),
                            );
                          } else {
                            return DSTouchable(
                              onPress: () {},
                              child: Text("", style: context.t12.light),
                            );
                          }
                        })
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ]),
      ]),
    );
  }

  Widget payStepView() {
    final widgets = <Widget>[];
    if (stepList.isNotEmpty) {
      for (int i = 0; i < stepList.length; i++) {
        final step = stepList[i];
        final type = stepType[i];
        widgets.add(Row(
          children: [
            typeImage(type),
            const SizedBox(width: 8),
            typeView(step, type),
          ],
        ));
      }
    }

    return Column(
      children: widgets,
    );
  }

  ///左边图标
  Widget typeImage(PayStatus status) {
    if (status == PayStatus.finish) {
      return SizedBox(
        height: 60,
        child: DSImage.asset(
          "assets/images/settlein/icon_checkbox.png",
          width: 19,
          height: 19,
        ),
      );
    } else if (status == PayStatus.being) {
      return SizedBox(
        child: DSImage.asset(
          "assets/images/settlein/icon_dot.png",
          width: 19,
          height: 19,
        ),
      );
    } else {
      return SizedBox(
        child: DSImage.asset(
          "assets/images/settlein/icon_checkbox_e.png",
          width: 19,
          height: 19,
        ),
      );
    }
  }

  ///右边图片
  Widget typeView(
      UserInfoResponseDataStepInfoStepList stepInfo, PayStatus status) {
    String title = "请完成支付";
    String textContent = "请完成支付";
    final payTimeFormat = stepInfo.modifiedTime ?? "0";
    final dayTime =
        DateTime.fromMillisecondsSinceEpoch(int.parse(payTimeFormat))
            .format(format: "yyyy年MM月dd日HH:mm");
    if (status == PayStatus.finish) {
      title = "已完成支付";
      textContent = dayTime;
    } else if (status == PayStatus.being) {
      title = "请完成支付";
      textContent = "请完成支付";
    } else {
      title = "等待支付";
      textContent = "前置支付未完成";
    }
    return Obx(() {
      final step = _controller.stepInfo.steps ?? "1";
      String step1 = "1";
      if (stepInfo.step != null) {
        step1 = stepInfo.step ?? "";
      }
      String text = "(" + step1 + "/" + step + ")";

      return Container(
          decoration: const BoxDecoration(
              image: DecorationImage(
            fit: BoxFit.contain,
            image: AssetImage("assets/images/settlein/step_pay_bg.png"),
          )),
          padding: const EdgeInsets.all(12),
          height: 60,
          width: 310,
          child: Column(children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: context.t12.color_ffffff(context),
                ),
                if (step != "")
                  Text(
                    text,
                    style: context.t12.color_ffffff(context),
                  ),
                const Expanded(child: SizedBox()),
                Text("￥${Util.getPriceInFen2yuan(stepInfo.fee ?? "0")}",
                    style: context.t12.color_ffffff(context))
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  textContent,
                  style: context.t12.color_ffffff(context),
                )
              ],
            )
          ]));
    });
  }
}
