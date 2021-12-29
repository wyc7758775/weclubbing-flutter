import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/bindings/settle_in_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/settle_key.dart';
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
    name: SettlePageKeys.settleIn,
    binding: SettleInBinding,
    middlewares: [MustSignIn])

/// 入驻页面
class SettleIn extends StatelessWidget {
  /// 构造
  SettleIn({Key? key}) : super(key: key);

  /// 初始化控制器
  final controller = Get.find<SettleInController>();

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        showAppBar: false,
        backgroundColor: context.color_f8f8f8,
        body: Column(
          children: [
            Center(
              child: Container(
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
                          '入驻掌创人生',
                          style:
                              context.t17.copyWith(color: context.color_white),
                        ),
                      ],
                    ),
                    DSTouchable(
                        onPress: () {
                          DSToast.show(text: "公共事务");

                          controller.checkInType = SettleTypeKeys.official;
                          controller.setSettleTitle();
                          controller.getFeeInfo("", "", []);
                          Get.toNamed<dynamic>(SettlePageKeys.settleInSubmit);
                        },
                        child: Row(
                          children: [
                            Text(
                              '公共事务',
                              style: context.t12
                                  .copyWith(color: context.color_white),
                            ),
                            Icon(Icons.arrow_forward_ios,
                                color: context.color_white, size: 12),
                            const SizedBox(width: 12),
                          ],
                        )),
                  ],
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    getPerson(context),
                    const SizedBox(height: 12),
                    getCompany(context),
                  ],
                ),
              ),
            ),
            DSTouchable(
                onPress: () {
                  //DSToast.show(text: '去入驻');
                  controller.chooseSettleIn(controller.touchItem);
                  // controller.checkInType =
                  //     controller.touchItem.merchantType ?? "";
                  controller.setSettleTitle();
                  Get.toNamed<dynamic>(SettlePageKeys.settleInSubmit,
                      parameters: {});
                },
                child: Container(
                    height: 70,
                    width: MediaQuery.of(context).size.width,
                    color: context.color_white,
                    padding: const EdgeInsets.all(12.0),
                    child: Obx(() {
                      if (controller.chooseItem.imgBtn == null) {
                        return const SizedBox();
                      } else {
                        return DSImage.network(
                            controller.chooseItem.imgBtn ?? "");
                      }
                    }))),
          ],
        ));
  }

  /// 个人版
  Widget getPerson(BuildContext context) {
    return Obx(() {
      if (controller.data.isEmpty) {
        return const SizedBox();
      } else {
        return Container(
          decoration: BoxDecoration(
              color: context.color_white,
              borderRadius: const BorderRadius.all(Radius.circular(20))),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(12, 12, 0, 12),
                child: Row(
                  children: [
                    Obx(() =>
                        DSImage.network(getUrl(1), width: 30, height: 30)),
                    const SizedBox(width: 5),
                    Text('个人版', style: context.t16),
                  ],
                ),
              ),
              Obx(() => Column(
                    children: controller.data
                        .map((e) => e.groupName == "个人版"
                            ? Stack(
                                children: [
                                  DSTouchable(
                                      onPress: () {
                                        //DSToast.show(text: '跳去web');
                                        controller.touchItem = e;
                                        controller.chooseSettleIn(e);
                                        Get.toNamed<dynamic>(
                                            SettlePageKeys.settleInTypeDetail);
                                      },
                                      child: Container(
                                        margin:
                                            const EdgeInsets.only(bottom: 12),
                                        child: DSImage.network(
                                          e.imgItem ?? "",
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width -
                                              24,
                                        ),
                                      )),
                                  Positioned(
                                      top: 12,
                                      right: 12,
                                      child: DSTouchable(
                                        onPress: () {
                                          controller.chooseItem = e;
                                          controller.chooseSettleIn(e);
                                        },
                                        child: Obx(() {
                                          String path =
                                              "assets/images/settlein/btn_ruzhu_nochoice.png";
                                          if (e.merchantType ==
                                              controller
                                                  .chooseItem.merchantType) {
                                            path =
                                                "assets/images/settlein/btn_ruzhu_choice.png";
                                          }
                                          return DSImage.asset(path,
                                              width: 60, height: 26);
                                        }),
                                      ))
                                ],
                              )
                            : Container())
                        .toList(),
                  )),
            ],
          ),
        );
      }
    });
  }

  /// 企业版
  Widget getCompany(BuildContext context) {
    return Obx(() {
      if (controller.data.isEmpty) {
        return const SizedBox();
      } else {
        return Container(
          decoration: BoxDecoration(
              color: context.color_white,
              borderRadius: const BorderRadius.all(Radius.circular(20))),
          margin: const EdgeInsets.only(top: 12),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(12, 12, 0, 12),
                child: Row(
                  children: [
                    Obx(() =>
                        DSImage.network(getUrl(2), width: 30, height: 30)),
                    const SizedBox(width: 5),
                    Text('企业版', style: context.t16),
                  ],
                ),
              ),
              Obx(() => Column(
                    children: controller.data
                        .map((e) => e.groupName == "企业版"
                            ? Stack(
                                children: [
                                  DSTouchable(
                                    onPress: () {
                                      //DSToast.show(text: '跳去web');
                                      controller.touchItem = e;
                                      controller.chooseSettleIn(e);
                                      Get.toNamed<dynamic>(
                                          SettlePageKeys.settleInTypeDetail);
                                    },
                                    child: Container(
                                      margin: const EdgeInsets.only(bottom: 12),
                                      child: DSImage.network(
                                        e.imgItem ?? "",
                                        width:
                                            MediaQuery.of(context).size.width -
                                                24,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                      top: 12,
                                      right: 12,
                                      child: DSTouchable(
                                        onPress: () {
                                          controller.chooseItem = e;
                                          controller.chooseSettleIn(e);
                                        },
                                        child: Obx(() {
                                          String path =
                                              "assets/images/settlein/btn_ruzhu_nochoice.png";
                                          if (e.merchantType ==
                                              controller
                                                  .chooseItem.merchantType) {
                                            path =
                                                "assets/images/settlein/btn_ruzhu_choice.png";
                                          }
                                          return DSImage.asset(path,
                                              width: 60, height: 26);
                                        }),
                                      ))
                                ],
                              )
                            : Container())
                        .toList(),
                  )),
            ],
          ),
        );
      }
    });
  }

  ///  1个人icon 2企业icon
  String getUrl(int i) {
    if (controller.data.isNotEmpty) {
      for (var list in controller.data) {
        if (i == 1 && list.groupName == "个人版" && list.groupIcon != null) {
          return list.groupIcon!;
        }
        if (i == 2 && list.groupName == "企业版" && list.groupIcon != null) {
          return list.groupIcon!;
        }
      }
    }
    return "";
  }
}
