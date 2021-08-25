import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/profit_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/field/field.dart';
import 'package:weclubbing_design/widgets/field/field_theme.dart';

/// 身份验证
@GetXRouteGetPage(
    name: UserPageKeys.identityAuthentication, binding: ProfitBinding)
class IdConfirm extends GetView<ProfitController> {
  ///
  IdConfirm({Key? key}) : super(key: key);

  /// 正面
  final front = "".obs;

  /// 背面
  final back = "".obs;

  /// 姓名
  final name = "".obs;

  /// 证件号码
  final idNo = "".obs;

  /// 证件有效期
  final effectiveDate = "".obs;

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      appBarColor: DSColors.white,
      titleLabel: "身份认证",
      titleStyle: TextStyle(color: DSColors.black),
      leadingColor: DSColors.black,
      body: SingleChildScrollView(
        child: Column(
          children: [getPicture(), getMessage(), getAction()],
        ),
      ),
    );
  }

  /// 身份证照片
  Widget getPicture() {
    return Container(
      color: DSColors.white,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DSText(
            data: "拍摄/上传二代身份证",
            style: TextStyle(color: DSColors.black, fontSize: 14),
          ),
          const SizedBox(
            height: 15,
          ),
          Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    DSText(
                      data: "拍摄/上传身份证国徽面",
                      style: TextStyle(fontSize: 12, color: DSColors.black9),
                    ),
                    const SizedBox(
                      height: 6,
                    ),
                    AspectRatio(
                      aspectRatio: 150 / 90,
                      child: ClipRRect(
                        borderRadius:
                            const BorderRadius.all(Radius.circular(8)),
                        child: front.value.isEmpty
                            ? Container(
                                decoration:
                                    BoxDecoration(color: DSColors.color_EE),
                                child: Center(
                                  child: Container(
                                    width: 40,
                                    height: 40,
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                            color: DSColors.color_D8),
                                        color: DSColors.white,
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(6))),
                                    child: Center(
                                      child: Icon(
                                        Icons.add,
                                        size: 25,
                                        color: DSColors.primaryColor,
                                      ),
                                    ),
                                  ),
                                ),
                              )
                            : Image.network(
                                CardCommon.longImage,
                                fit: BoxFit.cover,
                              ),
                      ),
                    )
                  ],
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              Expanded(
                child: Column(
                  children: [
                    DSText(
                      data: "拍摄/上传身份证国徽面",
                      style: TextStyle(fontSize: 12, color: DSColors.black9),
                    ),
                    const SizedBox(
                      height: 6,
                    ),
                    AspectRatio(
                      aspectRatio: 150 / 90,
                      child: ClipRRect(
                        borderRadius:
                            const BorderRadius.all(Radius.circular(8)),
                        child: back.value.isEmpty
                            ? Container(
                                decoration:
                                    BoxDecoration(color: DSColors.color_EE),
                                child: Center(
                                  child: Container(
                                    width: 40,
                                    height: 40,
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                            color: DSColors.color_D8),
                                        color: DSColors.white,
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(6))),
                                    child: Center(
                                      child: Icon(
                                        Icons.add,
                                        size: 25,
                                        color: DSColors.primaryColor,
                                      ),
                                    ),
                                  ),
                                ),
                              )
                            : Image.network(
                                CardCommon.longImage,
                                fit: BoxFit.cover,
                              ),
                      ),
                    )
                  ],
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  /// 身份信息
  Widget getMessage() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      color: DSColors.white,
      child: DSFieldTheme(
        data: DSFieldThemeData(
          paddingHorizontal: 0,
          titleColor: DSColors.black3,
          inputColor: DSColors.black3,
          hintColor: DSColors.black9,
        ),
        child: Column(
          children: [
            SizedBox(
              height: 45,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  DSText(
                    data: "证件识别结果",
                    style: TextStyle(color: DSColors.black3, fontSize: 14),
                  ),
                  DSText(
                    data: "如识别不准确，请手动修改",
                    style: TextStyle(fontSize: 12, color: DSColors.black9),
                  ),
                ],
              ),
            ),
            Container(
              height: 45,
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: DSColors.color_EE)),
              ),
              child: Center(
                child: DSField.input(
                  textAlign: TextAlign.end,
                  title: "姓名",
                  hint: "您的真实姓名",
                  value: name.value,
                  change: (value) {
                    name(value);
                  },
                ),
              ),
            ),
            Container(
                height: 45,
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: DSColors.color_EE)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DSText(
                      data: "证件类型",
                      style: TextStyle(color: DSColors.black3, fontSize: 14),
                    ),
                    DSText(
                      data: "身份证",
                      style: TextStyle(color: DSColors.black3, fontSize: 14),
                    ),
                  ],
                )),
            Container(
              height: 45,
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: DSColors.color_EE)),
              ),
              child: Center(
                child: DSField.input(
                  title: "证件号码",
                  textAlign: TextAlign.end,
                  value: name.value,
                  hint: "请输入证件号码",
                  change: (value) {
                    name(value);
                  },
                ),
              ),
            ),
            Container(
                height: 45,
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: DSColors.color_EE)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DSText(
                      data: "证件有效期",
                      style: TextStyle(color: DSColors.black3, fontSize: 14),
                    ),
                    DSText(
                      data: effectiveDate.value,
                      style: TextStyle(color: DSColors.black3, fontSize: 14),
                    ),
                  ],
                )),
          ],
        ),
      ),
    );
  }

  /// 提交
  Widget getAction() {
    return Column(
      children: [
        DSTouchable(
          onPress: submit,
          child: Container(
            margin:
                const EdgeInsets.only(left: 12, right: 12, top: 20, bottom: 40),
            height: 40,
            decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(20)),
                color: DSColors.primaryColor),
            child: Center(
              child: DSText(
                data: "提交审核",
                style: TextStyle(color: DSColors.white, fontSize: 16),
              ),
            ),
          ),
        ),
        DSText(
          data: "信息仅用于身份验证，我们保障您的信息安全",
          style: TextStyle(fontSize: 12, color: DSColors.color_728fc6),
        )
      ],
    );
  }

  /// 提交
  void submit() {
    Get.toNamed<dynamic>(UserPageKeys.idConfirmResult);
  }
}
