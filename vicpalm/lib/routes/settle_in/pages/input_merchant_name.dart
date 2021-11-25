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

@GetXRouteGetPage(
    name: SettlePageKeys.inputMerchantName, middlewares: [MustSignIn])

/// 填写企业名称
class InputMerchantName extends StatefulWidget {
  ///
  const InputMerchantName({Key? key}) : super(key: key);

  @override
  _InputMerchantName createState() => _InputMerchantName();
}

class _InputMerchantName extends State<InputMerchantName> {
  ///长名称
  final name = "".obs;

  ///短名称
  final shortName = "".obs;

  ///长名称
  final textLongController = TextEditingController();

  ///短名称
  final textShortController = TextEditingController();

  ///初始化
  @override
  void initState() {
    super.initState();

    ///赋值
    name(Get.parameters["name"] as String);
    shortName(Get.parameters["shortName"] as String);
    textLongController.text = name.value;
    textShortController.text = shortName.value;
  }

  /// 初始化控制器
  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: "企业名称",
        backgroundColor: context.color_f8f8f8,
        body: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("企业全称", style: context.t16.normal),
                  Container(
                    ///限制宽度
                    width: 343,
                    height: 50,
                    padding: const EdgeInsets.only(left: 8, right: 8),
                    margin: const EdgeInsets.only(top: 8),
                    decoration: BoxDecoration(
                        color: context.color_f1f2f5,
                        borderRadius: const BorderRadius.all(
                          Radius.circular(12),
                        )),
                    child: TextField(
                      controller: textLongController,
                      maxLines: 1,
                      maxLength: 20,
                      textAlign: TextAlign.start,
                      style: context.t16.normal,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.zero,
                        hintText: "请填写全称（必填）",
                        counterText: '',
                        hintStyle: context.t12.light,
                        border: const OutlineInputBorder(
                          borderSide: BorderSide.none,
                        ),
                      ),
                      onChanged: (val) {
                        ///
                        name.value = val;
                      },
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text("企业简称", style: context.t16.normal),
                  Container(
                    ///限制宽度
                    width: 343,
                    height: 50,
                    padding: const EdgeInsets.only(left: 8, right: 8),
                    margin: const EdgeInsets.only(top: 8),
                    decoration: BoxDecoration(
                        color: context.color_f1f2f5,
                        borderRadius: const BorderRadius.all(
                          Radius.circular(12),
                        )),
                    child: TextField(
                      controller: textShortController,
                      maxLines: 1,
                      maxLength: 20,
                      textAlign: TextAlign.start,
                      style: context.t16.normal,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.zero,
                        hintText: "请填写简称（必填）",
                        counterText: '',
                        hintStyle: context.t12.light,
                        border: const OutlineInputBorder(
                          borderSide: BorderSide.none,
                        ),
                      ),
                      onChanged: (val) {
                        ///
                        shortName.value = val;
                      },
                    ),
                  ),
                ],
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
                  final map = <String, String>{};
                  map["name"] = name.value;
                  map["shortName"] = shortName.value;
                  Get.back<dynamic>(result: map);
                },
              ),
            )
          ],
        ));
  }
}
