import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/bindings/settle_in_binding.dart';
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
        body: SingleChildScrollView(
          child: Column(
            children: [
              Center(
                child: Container(
                  height: 100,
                  color: context.color_2e6dff,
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
                            style: context.t17
                                .copyWith(color: context.color_white),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Text(
                            '公共事务',
                            style: context.t12
                                .copyWith(color: context.color_white),
                          ),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: context.color_white,
                            size: 12,
                          ),
                          const SizedBox(width: 12),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Column(
                children: [
                  getPerson(context),
                  const SizedBox(height: 12),
                  getCompany(context),
                ],
              ),
            ],
          ),
        ));
  }

  /// 个人版
  Widget getPerson(BuildContext context) {
    return Container(
      color: context.color_white,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(12, 12, 0, 12),
            child: Row(
              children: [
                Obx(() => DSImage.network(getUrl(1), width: 30, height: 30)),
                const SizedBox(width: 5),
                Text('个人版', style: context.t16),
              ],
            ),
          ),
          Obx(() => Column(
                children: controller.data
                    .map((e) => e.groupName == "个人版"
                        ? Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            child: DSImage.network(
                              e.imgItem ?? "",
                              width: MediaQuery.of(context).size.width - 24,
                            ),
                          )
                        : Container())
                    .toList(),
              )),
        ],
      ),
    );
  }

  /// 企业版
  Widget getCompany(BuildContext context) {
    return Container(
      color: context.color_white,
      margin: const EdgeInsets.only(top: 12),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(12, 12, 0, 12),
            child: Row(
              children: [
                Obx(() => DSImage.network(getUrl(2), width: 30, height: 30)),
                const SizedBox(width: 5),
                Text('企业版', style: context.t16),
              ],
            ),
          ),
          Obx(() => Column(
                children: controller.data
                    .map((e) => e.groupName == "企业版"
                        ? Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            child: DSImage.network(
                              e.imgItem ?? "",
                              width: MediaQuery.of(context).size.width - 24,
                            ),
                          )
                        : Container())
                    .toList(),
              )),
        ],
      ),
    );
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
