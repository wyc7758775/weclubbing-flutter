import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/app/services/app_service.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/profit_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:com_weclubbing_vicpalm/widgets/uploader/aliyun_oss_uploader.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

/// 身份验证
@GetXRouteGetPage(
    name: UserPageKeys.identityAuthentication, binding: ProfitBinding)
class IdConfirm extends StatefulWidget {
  ///
  const IdConfirm({Key? key}) : super(key: key);

  @override
  _IdConfirmState createState() => _IdConfirmState();
}

class _IdConfirmState extends State<IdConfirm> with AppService {
  /// 正面
  final front = "".obs;

  /// 背面
  final back = "".obs;

  /// 姓名
  final name = TextEditingController();

  /// 证件号码
  final idNo = TextEditingController();

  /// 证件有效期开始
  final validST = "".obs;

  /// 证件有效期结束
  final validET = "".obs;

  final controller = Get.find<ProfitController>();

  final frontController = AliyunOssUploaderController();
  final backController = AliyunOssUploaderController();

  @override
  void initState() {
    super.initState();
    // Future.delayed(Duration.zero, () {
    //   controller.getUserIDState();
    // });
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "身份认证",
      body: DSLoader(
        request: () async {
          await controller.getUserIDState();
          return const DSLoaderEvent.done();
        },
        builder: (BuildContext context) {
          return SingleChildScrollView(
            child: Column(
              children: [
                getPicture(),
                getMessage(),
                getAction(),
              ],
            ),
          );
        },
      ),
    );
  }

  /// 身份证照片
  Widget getPicture() {
    final frontList = <String>[];
    final backList = <String>[];
    if ((controller.userIdState.value.urls ?? "").isNotEmpty) {
      final temp = controller.userIdState.value.urls ?? "";
      final urls = json.decode(temp) as List;
      if (urls.isNotEmpty) {
        front(urls[0].toString());
        frontList.add(urls[0].toString());
      }
      if (urls.length > 1) {
        back(urls[1].toString());
        backList.add(urls[1].toString());
      }
    }

    return Container(
      color: DSColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            color: DSColors.color_F8,
            child: Row(
              children: [
                Text(
                  "拍摄/上传二代身份证",
                  style: TextStyle(
                    color: DSColors.black3,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(
                  width: 8,
                ),
                Icon(
                  Icons.error_outline,
                  size: 20,
                  color: controller.userIdState.value.status == 2
                      ? DSColors.black9
                      : DSColors.color_FF6300,
                ),
                const SizedBox(width: 4),
                Text(
                  controller.userIdState.value.status == 0
                      ? "审核不通过"
                      : controller.userIdState.value.status == 1
                          ? "审核中"
                          : controller.userIdState.value.status == 2
                              ? "已认证"
                              : "未认证",
                  style: TextStyle(
                      fontSize: 14,
                      color: controller.userIdState.value.status == 2
                          ? DSColors.black9
                          : DSColors.color_FF6300),
                ),
              ],
            ),
          ),
          if (controller.userIdState.value.status == 0)
            Container(
              padding: const EdgeInsets.only(left: 12, right: 12, bottom: 12),
              color: DSColors.color_F8,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      "原因：${controller.userIdState.value.memo ?? ""}",
                      style: TextStyle(
                          fontSize: 14,
                          color: controller.userIdState.value.status == 2
                              ? DSColors.black9
                              : DSColors.color_FF6300),
                    ),
                  ),
                ],
              ),
            ),
          Container(
            padding:
                const EdgeInsets.only(left: 22, right: 22, top: 26, bottom: 18),
            color: DSColors.white,
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      DSFilePicker(
                        column: 1,
                        cellRatio: 92 / 149,
                        fileList: frontList,
                        callBack: (value) {
                          if (value.isNotEmpty && value[0].url != null) {
                            String url = value[0].url!;
                            front(url);
                            submitIdFront(0);
                          }
                        },
                        addBuilder:
                            (BuildContext context, Size size, Function action) {
                          return DSTouchable(
                            onPress: () {
                              action();
                            },
                            child: Container(
                              width: size.width,
                              height: size.height,
                              color: DSColors.white,
                              child: Image.asset(
                                "assets/images/my_profit/icon_my_profit_national emblem.png",
                                fit: BoxFit.fill,
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  width: 33,
                ),
                Expanded(
                  child: Column(
                    children: [
                      DSFilePicker(
                        column: 1,
                        cellRatio: 92 / 149,
                        fileList: backList,
                        callBack: (value) {
                          if (value.isNotEmpty && value[0].url != null) {
                            String url = value[0].url!;
                            back(url);
                            submitIdFront(1);
                          }
                        },
                        addBuilder:
                            (BuildContext context, Size size, Function action) {
                          return DSTouchable(
                            onPress: () {
                              action();
                            },
                            child: Container(
                              width: size.width,
                              height: size.height,
                              color: DSColors.white,
                              child: Image.asset(
                                "assets/images/my_profit/icon_my_profit_national emblem.png",
                                fit: BoxFit.fill,
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  /// 身份信息
  Widget getMessage() {
    if (controller.userIdState.value.validST != null &&
        controller.userIdState.value.validET != null) {
      validST(DateTime.fromMillisecondsSinceEpoch(
              controller.userIdState.value.validST!)
          .format(format: "yyyy.MM.dd"));
      validET(DateTime.fromMillisecondsSinceEpoch(
              controller.userIdState.value.validET!)
          .format(format: "yyyy.MM.dd"));
    }
    name.text = controller.userIdState.value.name ?? "";
    idNo.text = controller.userIdState.value.url ?? "";

    return Container(
      padding: const EdgeInsets.only(left: 12),
      margin: const EdgeInsets.only(top: 12, bottom: 25),
      color: DSColors.white,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.only(right: 12),
            height: 48,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "证件识别结果",
                  style: TextStyle(
                    color: DSColors.black3,
                    fontSize: 15,
                  ),
                ),
                Text(
                  "如识别不准确，请手动修改",
                  style: TextStyle(fontSize: 14, color: DSColors.black6),
                ),
              ],
            ),
          ),
          Container(
            height: 45,
            padding: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              border: Border(
                  bottom: BorderSide(width: 0.5, color: DSColors.borderColor)),
            ),
            child: getKeyInput("姓名", "您的真实姓名", name),
          ),
          Container(
              height: 45,
              padding: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                border: Border(
                    bottom:
                        BorderSide(width: 0.5, color: DSColors.borderColor)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "证件类型",
                    style: TextStyle(color: DSColors.black3, fontSize: 15),
                  ),
                  Text(
                    "身份证",
                    style: TextStyle(color: DSColors.black6, fontSize: 15),
                  ),
                ],
              )),
          Container(
            height: 45,
            padding: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              border: Border(
                  bottom: BorderSide(width: 0.5, color: DSColors.borderColor)),
            ),
            child: getKeyInput(
              "证件号码",
              "请输入证件号码",
              idNo,
              type: TextInputType.number,
            ),
          ),
          DSTouchable(
            onPress: () {
              DSDatetimePicker.show(
                  type: DSDatetimePickerType.date,
                  maxDate: DateTime.now().add(const Duration(
                    hours: 23,
                  )),
                  defaultDate: validST.value.isEmpty
                      ? DateTime.now().add(const Duration(
                          days: -2,
                        ))
                      : DateTime.parse(validST.value.replaceAll(".", "-")),
                  onConfirm: (value) {
                    final start = value.format(format: "yyyy.MM.dd");

                    DSDatetimePicker.show(
                        type: DSDatetimePickerType.date,
                        minDate:
                            DateTime.parse(validET.value.replaceAll(".", "-")),
                        defaultDate: validST.value.isEmpty
                            ? DateTime.now().add(const Duration(
                                days: -1,
                              ))
                            : DateTime.parse(validET.value.replaceAll(".", "-"))
                                .add(const Duration(
                                hours: 23,
                              )),
                        onConfirm: (value) {
                          final end = value.format(format: "yyyy.MM.dd");

                          validST(start);
                          validET(end);
                        });
                  });
            },
            child: Container(
                height: 45,
                padding: const EdgeInsets.only(right: 12),
                decoration: BoxDecoration(
                  border: Border(
                      bottom:
                          BorderSide(width: 0.5, color: DSColors.borderColor)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "证件有效期",
                      style: TextStyle(
                        color: DSColors.black3,
                        fontSize: 15,
                      ),
                    ),
                    Expanded(
                      child: Obx(() {
                        final effectiveDate = validST.value.isEmpty
                            ? ""
                            : "${validST.value}-${validET.value}";
                        return Text(
                          effectiveDate,
                          style:
                              TextStyle(color: DSColors.black6, fontSize: 15),
                          textAlign: TextAlign.end,
                        );
                      }),
                    ),
                    Icon(
                      Icons.keyboard_arrow_right,
                      size: 20,
                      color: DSColors.black6,
                    )
                  ],
                )),
          ),
        ],
      ),
    );
  }

  Widget getKeyInput(
      String title, String hint, TextEditingController controller,
      {TextInputType? type}) {
    return Container(
      height: 45,
      decoration: BoxDecoration(
        border:
            Border(bottom: BorderSide(width: 0.5, color: DSColors.borderColor)),
      ),
      child: Row(
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 15, color: DSColors.black3),
          ),
          Expanded(
            child: TextField(
              keyboardType: type,
              controller: controller,
              maxLines: 1,
              style: TextStyle(color: DSColors.black6, fontSize: 15),
              textAlign: TextAlign.end,
              decoration: InputDecoration(
                  isDense: true,
                  border: InputBorder.none,
                  hintText: hint,
                  hintStyle: TextStyle(color: DSColors.black6, fontSize: 15),
                  contentPadding: EdgeInsets.zero),
            ),
          )
        ],
      ),
    );
  }

  /// 身份证提交
  void submitIdFront(int type) {
    /// 0人像，1国徽
    controller
        .getIdMsgByImage(type == 0 ? back.value : front.value, type)
        .then((value) {
      if (value != null) {
        if (type == 0) {
          if (value.name == null && value.num == null) {
            DSToast.show(text: "抱歉，无法识别当前图片，请重新上传");
            return;
          }
          name.text = value.name ?? "";
          idNo.text = value.num ?? "";
        } else {
          if (value.startDate != null) {
            validST(
                DateTime.parse(value.startDate!).format(format: "yyyy.MM.dd"));
            validET(
                DateTime.parse(value.endDate!).format(format: "yyyy.MM.dd"));
          } else {
            DSToast.show(text: "抱歉，无法识别当前图片，请重新上传");
          }
        }
      }
    });
  }

  /// 提交
  Widget getAction() {
    return Column(
      children: [
        DSTouchable(
          onPress: submit,
          child: Container(
            margin: const EdgeInsets.only(left: 12, right: 12, bottom: 24),
            height: 44,
            decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(20)),
                color: DSColors.primaryColor),
            child: Center(
              child: Text(
                "提交审核",
                style: TextStyle(color: DSColors.white, fontSize: 15),
              ),
            ),
          ),
        ),
        Text(
          "信息仅用于身份验证，我们保障您的信息安全",
          style: TextStyle(fontSize: 13, color: DSColors.color_728fc6),
        )
      ],
    );
  }

  /// 提交
  void submit() {
    if (front.value.isEmpty) {
      DSToast.show(text: "请上传身份证国徽面照片");
      return;
    } else if (back.value.isEmpty) {
      DSToast.show(text: "请上传身份证人像面照片");
      return;
    } else if (name.text.isEmpty) {
      DSToast.show(text: "请输入姓名");
      return;
    } else if (idNo.text.isEmpty) {
      DSToast.show(text: "请输入证件号码");
      return;
    } else if (validST.value.isEmpty || validET.value.isEmpty) {
      DSToast.show(text: "请重新识别身份证有效期");
      return;
    }

    final sd = DateTime.parse(validST.value.replaceAll(".", "-"))
        .millisecondsSinceEpoch;
    final ed = DateTime.parse(validET.value.replaceAll(".", "-"))
        .millisecondsSinceEpoch;
    bool isMatch = true;
    if ((controller.userIdState.value.urls ?? "").isNotEmpty) {
      final temp = controller.userIdState.value.urls ?? "";
      final urls = json.decode(temp) as List;

      if (urls.length == 1) {
        isMatch = front.value == urls[0].toString();
      } else if (urls.length > 1) {
        isMatch = back.value == urls[1].toString() &&
            front.value == urls[0].toString();
      }
    }
    if (sd == controller.userIdState.value.validST &&
        ed == controller.userIdState.value.validET &&
        name.text == controller.userIdState.value.name &&
        idNo.text == controller.userIdState.value.url &&
        !isMatch) {
      DSToast.show(text: "您当前没有做任何修改");
      return;
    }
    controller
        .submitIdConfirm(
            name: name.text,
            url: idNo.text,
            urls: [front.value, back.value],
            validST: "2021-01-01",
            validET: "2021-01-02")
        .then((value) {
      if (value) {
        Get.toNamed<dynamic>(UserPageKeys.idConfirmResult);
      }
    });
  }
}
