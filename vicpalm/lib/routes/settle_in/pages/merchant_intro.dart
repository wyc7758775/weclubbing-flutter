import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

@GetXRouteGetPage(name: SettlePageKeys.introMerchant, middlewares: [MustSignIn])

/// 企业介绍
class IntroMerchant extends StatefulWidget {
  ///
  const IntroMerchant({Key? key}) : super(key: key);

  @override
  _IntroMerchant createState() => _IntroMerchant();
}

class _IntroMerchant extends State<IntroMerchant> {
  ///企业类型
  final intro = "".obs;

  final textController = TextEditingController();

  ///初始化
  @override
  void initState() {
    super.initState();

    ///赋值
    intro(Get.parameters["intro"] as String);
    textController.text = intro.value;
  }

  /// 初始化控制器
  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: "企业简介",
        backgroundColor: context.color_f8f8f8,
        body: Column(
          children: [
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
                  hintText: "请填写企业介绍",
                  counterText: '',
                  hintStyle: context.t12.light,
                  border: const OutlineInputBorder(
                    borderSide: BorderSide.none,
                  ),
                ),
                onChanged: (val) {
                  ///
                  intro.value = val;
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
                  Get.back<dynamic>(result: intro.value);
                },
              ),
            )
          ],
        ));
  }
}
