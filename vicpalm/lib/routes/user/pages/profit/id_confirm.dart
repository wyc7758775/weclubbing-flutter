import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/app/services/app_service.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/profit_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:com_weclubbing_vicpalm/widgets/uploader/aliyun_oss_uploader.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/field/field.dart';
import 'package:weclubbing_design/widgets/field/field_theme.dart';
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
  final name = "".obs;

  /// 证件号码
  final idNo = "".obs;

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
    Future.delayed(Duration.zero, () {
      controller.getUserIDState().then((value) {
        if (controller.userIdState.value.id != null) {
          final temp = controller.userIdState.value.urls ?? "";
          final urls = json.decode(temp) as List;
          // if (urls.isNotEmpty) {
          //   frontController
          //       .assignAll([AliyunOssUploaderItem(url: urls[0].toString())]);
          //   backController
          //       .assignAll([AliyunOssUploaderItem(url: urls[1].toString())]);
          // }
          setState(() {});
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "身份认证",
      body: SingleChildScrollView(
        child: Column(
          children: [
            getPicture(),
            getMessage(),
            getAction(),
          ],
        ),
      ),
    );
  }

  /// 身份证照片
  Widget getPicture() {
    final temp = controller.userIdState.value.urls ?? "";
    final urls = json.decode(temp) as List;
    final frontList = <String>[];
    final backList = <String>[];
    if (urls.isNotEmpty) {
      front(urls[0].toString());
      frontList.add(urls[0].toString());
    }
    if (urls.length > 1) {
      back(urls[1].toString());
      backList.add(urls[1].toString());
    }

    return Container(
      color: DSColors.white,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              DSText(
                data: "拍摄/上传二代身份证",
                style: TextStyle(color: DSColors.black, fontSize: 14),
              ),
              const SizedBox(
                width: 8,
              ),
              Icon(
                Icons.error_outline,
                size: 15,
                color: controller.userIdState.value.status == 2
                    ? DSColors.black9
                    : DSColors.color_d60048,
              ),
              DSText(
                data: controller.userIdState.value.status == 0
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
                        : DSColors.color_d60048),
              )
            ],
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
                    DSFilePicker(
                      column: 1,
                      cellRatio: 0.6,
                      fileList: frontList,
                      callBack: (value) {
                        if (value.isNotEmpty && value[0].url != null) {
                          String url = value[0].url!;
                          front(url);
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
                            decoration: BoxDecoration(
                                color: DSColors.color_EE,
                                borderRadius: BorderRadius.circular(12)),
                            child: Center(
                              child: Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                    border:
                                        Border.all(color: DSColors.color_D8),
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
                          ),
                        );
                      },
                    ),
                    /*
                    AliyunOssUploader(
                      controller: frontController,
                      props: DSUploaderProps(
                        gutter: 0,
                        columnNum: 1,
                        showUploadWhenMaxCount: false,
                        value: [],
                        maxCount: 1,
                        uploadWidget: ClipRRect(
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
                        gridThemeData: DSGridThemeData(
                            itemHeight:
                                (MediaQuery.of(context).size.width - 24 - 10) /
                                    2 *
                                    90 /
                                    150),
                      ),
                      onChangeSuccess: (value) {
                        if (value.isNotEmpty) {
                          front(value[0].url);
                          submitIdFront(1);
                        }
                      },
                    ),

                     */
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
                      data: "拍摄/上传身份证人像面",
                      style: TextStyle(fontSize: 12, color: DSColors.black9),
                    ),
                    const SizedBox(
                      height: 6,
                    ),
                    DSFilePicker(
                      column: 1,
                      cellRatio: 0.6,
                      fileList: backList,
                      callBack: (value) {
                        if (value.isNotEmpty && value[0].url != null) {
                          String url = value[0].url!;
                          back(url);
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
                            decoration: BoxDecoration(
                                color: DSColors.color_EE,
                                borderRadius: BorderRadius.circular(12)),
                            child: Center(
                              child: Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                    border:
                                        Border.all(color: DSColors.color_D8),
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
                          ),
                        );
                      },
                    ),
                    /*
                    AliyunOssUploader(
                      controller: backController,
                      props: DSUploaderProps(
                        gutter: 0,
                        columnNum: 1,
                        showUploadWhenMaxCount: false,
                        value: [],
                        maxCount: 1,
                        uploadWidget: ClipRRect(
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
                        gridThemeData: DSGridThemeData(
                            itemHeight:
                                (MediaQuery.of(context).size.width - 24 - 10) /
                                    2 *
                                    90 /
                                    150),
                      ),
                      onChangeSuccess: (value) {
                        if (value.isNotEmpty) {
                          back(value[0].url);
                          submitIdFront(0);
                        }
                      },
                    ),
                    */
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
    if (controller.userIdState.value.validST != null &&
        controller.userIdState.value.validET != null) {
      validST(DateTime.fromMicrosecondsSinceEpoch(
              controller.userIdState.value.validST!)
          .format(format: "yyyy.MM.dd"));
      validET(DateTime.fromMicrosecondsSinceEpoch(
              controller.userIdState.value.validET!)
          .format(format: "yyyy.MM.dd"));
    }
    name(controller.userIdState.value.name);
    idNo(controller.userIdState.value.url);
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
                child: Obx(() {
                  return DSField.input(
                    textAlign: TextAlign.end,
                    title: "姓名",
                    hint: "您的真实姓名",
                    value: name.value,
                    change: (value) {
                      name(value);
                    },
                  );
                }),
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
                child: Obx(() {
                  return DSField.input(
                    title: "证件号码",
                    textAlign: TextAlign.end,
                    value: idNo.value,
                    hint: "请输入证件号码",
                    change: (value) {
                      idNo(value);
                    },
                  );
                }),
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
                    Obx(() {
                      final effectiveDate = "${validST.value}-${validET.value}";
                      return DSText(
                        data: effectiveDate,
                        style: TextStyle(color: DSColors.black3, fontSize: 14),
                      );
                    }),
                  ],
                )),
          ],
        ),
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
          name(value.name);
          idNo(value.num);
        } else {
          if (value.startDate != null) {
            validST(
                DateTime.parse(value.startDate!).format(format: "yyyy.MM.dd"));
            validET(
                DateTime.parse(value.endDate!).format(format: "yyyy.MM.dd"));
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
    if (front.value.isEmpty) {
      DSToast.show(text: "请上传身份证国徽面照片");
      return;
    } else if (back.value.isEmpty) {
      DSToast.show(text: "请上传身份证人像面照片");
      return;
    } else if (name.value.isEmpty) {
      DSToast.show(text: "请输入姓名");
      return;
    } else if (idNo.value.isEmpty) {
      DSToast.show(text: "请输入证件号码");
      return;
    } else if (validST.value.isEmpty || validET.value.isEmpty) {
      DSToast.show(text: "请重新识别身份证有效期");
      return;
    }
    controller
        .submitIdConfirm(
            name: name.value,
            url: idNo.value,
            urls: [front.value, back.value],
            validST: validST.value,
            validET: validET.value)
        .then((value) {
      if (value) {
        Get.toNamed<dynamic>(UserPageKeys.idConfirmResult);
      }
    });
  }
}
