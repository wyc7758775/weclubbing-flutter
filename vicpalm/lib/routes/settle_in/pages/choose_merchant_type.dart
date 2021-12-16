import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/widges/check_right_left_bg.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

@GetXRouteGetPage(
    name: SettlePageKeys.chooseMerchantType, middlewares: [MustSignIn])

/// 选择企业类型
class ChooseMerchantType extends StatefulWidget {
  ///
  const ChooseMerchantType({Key? key}) : super(key: key);

  @override
  _ChooseMerchantType createState() => _ChooseMerchantType();
}

class _ChooseMerchantType extends State<ChooseMerchantType> {
  ///理由
  final reason = "".obs;

  ///企业类型
  final nature = 0.obs;

  final textController = TextEditingController();

  ///初始化
  @override
  void initState() {
    super.initState();

    ///赋值
    nature(Get.arguments["nature"] as int);
    reason(Get.arguments["reason"] as String);
    textController.text = reason.value;
  }

  /// 初始化控制器
  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: "选择入驻类型",
        backgroundColor: context.color_f8f8f8,
        body: Obx(() {
          final choose = nature.value;
          return Column(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DSTouchable(
                        onPress: () {
                          nature.value = 0;
                        },
                        child: Row(
                          children: [
                            const SizedBox(height: 50),
                            if (choose == 0)
                              DSImage.asset(
                                "assets/images/settlein/icon_checkbox.png",
                                width: 20,
                                height: 20,
                              ),
                            if (choose != 0)
                              DSImage.asset(
                                "assets/images/settlein/icon_checkbox_e.png",
                                width: 20,
                                height: 20,
                              ),
                            const SizedBox(width: 8),
                            Text("个人入驻", style: context.t16.normal)
                          ],
                        )),
                    DSTouchable(
                        onPress: () {
                          nature.value = 1;
                        },
                        child: Row(
                          children: [
                            const SizedBox(height: 50),
                            if (choose == 1)
                              DSImage.asset(
                                "assets/images/settlein/icon_checkbox.png",
                                width: 20,
                                height: 20,
                              ),
                            if (choose != 1)
                              DSImage.asset(
                                "assets/images/settlein/icon_checkbox_e.png",
                                width: 20,
                                height: 20,
                              ),
                            const SizedBox(width: 8),
                            Text("企业入驻", style: context.t16.normal)
                          ],
                        ))
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(width: 16),
                  Text("请填写修改理由", style: context.t16.normal),
                ],
              ),
              Container(
                ///限制宽度
                width: 343,
                height: 130,
                padding: const EdgeInsets.only(left: 8, right: 8),
                margin: const EdgeInsets.only(top: 8),
                decoration: BoxDecoration(
                    color: context.color_f1f2f5,
                    borderRadius: const BorderRadius.all(
                      Radius.circular(12),
                    )),
                child: TextField(
                  controller: textController,
                  maxLines: 5,
                  maxLength: 20,
                  textAlign: TextAlign.start,
                  style: context.t16.normal,
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.all(10),
                    hintText: "请填写修改理由",
                    counterText: '',
                    hintStyle: context.t12.light,
                    border: const OutlineInputBorder(
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onChanged: (val) {
                    ///
                    reason.value = val;
                  },
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.only(left: 12, right: 12),
                child: DSButton(
                  text: "保存",
                  type: DSButtonType.primary,
                  size: DSButtonSize.large,
                  mainAxisSize: MainAxisSize.max,
                  onPress: () {
                    final map = <String, dynamic>{};
                    map["nature"] = nature.value;
                    map["reason"] = reason.value;
                    Get.back<dynamic>(result: map);
                  },
                ),
              )
            ],
          );
        }));
  }
}
