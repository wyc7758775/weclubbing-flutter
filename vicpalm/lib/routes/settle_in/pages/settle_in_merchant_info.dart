import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/bindings/Info_modify_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/html_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/settle_key.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/controllers/info_modify_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/widges/image_right_left_fill.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/widges/image_right_left_row.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/widges/quick_map_address.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/checkbox/checkbox.dart';
import 'package:weclubbing_design/widgets/dialog/dialog.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/settle_in/bindings/Info_modify_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

@GetXRouteGetPage(
    name: SettlePageKeys.settleInInfo,
    binding: InfoModifyBinding,
    middlewares: [MustSignIn])

///企业信息修改页面
class SettleInMerchantInfo extends StatefulWidget {
  /// 构造
  const SettleInMerchantInfo({Key? key}) : super(key: key);

  @override
  _SettleInMerchantInfoState createState() => _SettleInMerchantInfoState();
}

class _SettleInMerchantInfoState extends State<SettleInMerchantInfo> {
  /// 初始化控制器
  final _controller = Get.find<InfoModifyController>();
  final _userController = Get.find<UserController>();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final merchantType = _userController.merchantInfo.merchantType ?? "";
    return PageWidget(
        titleLabel: "企业填写",
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Container(
                    decoration: BoxDecoration(color: context.color_f1f2f5),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                    child: Column(
                      children: [
                        if (merchantType == SettleTypeKeys.merchant)
                          getMerchantType(),
                        getHeadImg(),
                        getMerchant(merchantType),
                        const SizedBox(
                          height: 12,
                        ),
                        QuickMapAddress(
                          warnText: _controller.getFailDetail("address"),
                          examineStatus:
                              _userController.merchantInfo.addrAudit == 2,
                        ),
                        const SizedBox(
                          height: 12,
                        ),
                        getCharge(),
                        const SizedBox(
                          height: 12,
                        ),
                        getImgBg(),
                        getDocs(),
                        getCommitment(),
                        getButtonImage(),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ));
  }

  ///按钮图片
  Widget getButtonImage() {
    return Obx(() {
      final change = _controller.changeSubmit;
      return Container(
          margin: const EdgeInsets.only(top: 8, bottom: 8),
          decoration: BoxDecoration(
              color:
                  change == true ? context.color_primary : context.color_grey3,
              borderRadius: const BorderRadius.all(
                Radius.circular(30),
              )),
          child: Row(
            children: [
              DSTouchable(
                  onPress: () {
                    //提交
                    if (change == true) {
                      _controller.packParams();
                    } else {
                      DSToast.show(text: '您未还未修改任何信息');
                    }
                  },
                  child: SizedBox(
                      width: 343,
                      height: 44,
                      child: Stack(
                        children: [
                          const SizedBox(width: 343, height: 44),
                          Align(
                            alignment: Alignment.center,
                            child: Text(
                              "提交修改",
                              style: context.t16.color_ffffff(context),
                            ),
                          ),
                        ],
                      )))
            ],
          ));
    });
  }

  ///普通企业
  Widget getMerchant(String type) {
    return Container(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          Container(
            padding:
                const EdgeInsets.only(top: 8, bottom: 8, right: 16, left: 16),
            decoration: BoxDecoration(
                color: context.color_ffffff,
                borderRadius: const BorderRadius.all(
                  Radius.circular(12),
                )),
            child: Column(
              children: [
                Obx(() {
                  return ImageRightLeftRow(
                    imagePath: "assets/images/settlein/checkinName.png",
                    leftText: "企业名称",
                    leftStyle: context.t16.normal,
                    arrowRight: true,
                    rightText: _controller.merchantName.value,
                    rightStyle: context.t12.light,
                    warnText: _controller.getFailDetail("name"),
                    examineStatus: _userController.merchantInfo.nameAudit == 2,
                    arrowPress: () {
                      Get.toNamed<dynamic>(SettlePageKeys.inputMerchantName,
                              parameters: {
                            "name": _controller.merchantName.value,
                            "shortName": _controller.merchantShortName.value,
                          })!
                          .then((dynamic value) {
                        ///
                        if (value != null && value["name"] != null) {
                          _controller.merchantShortName.value =
                              value["shortName"] as String;
                          _controller.merchantName.value =
                              value["name"] as String;
                        }
                      });
                    },
                  );
                }),
                Obx(() {
                  return ImageRightLeftRow(
                    imagePath: "assets/images/settlein/checkinCategory.png",
                    leftText: "企业分类",
                    leftStyle: context.t16.normal,
                    rightText: _controller.tagName.value,
                    rightStyle: context.t12.light,
                    warnText: _controller.getFailDetail("tagCode"),
                    examineStatus:
                        _userController.merchantInfo.tagCodeAudit == 2,
                    arrowRight: true,
                    arrowPress: () {
                      Get.toNamed<dynamic>(
                        GoodsManagePageKeys.businessIndustry,
                      )!
                          .then((dynamic value) {
                        if (value != null &&
                            value.code != null &&
                            value.name != null) {
                          String tagCode = value.code as String;

                          ///重新赋值
                          _controller.tagName.value = value.name as String;
                          _controller.tagList.clear();
                          _controller.tagList.add(tagCode);
                        }
                      });
                    },
                  );
                }),
                ImageRightLeftFill(
                  imagePath: "assets/images/settlein/checkinPhone.png",
                  leftText: "联系方式",
                  textInputType: TextInputType.phone,
                  leftStyle: context.t16.normal,
                  hintStyle: context.t12.light,
                  hintText: "请输入电话",
                  warnText: _controller.getFailDetail("phone"),
                  examineStatus: _userController.merchantInfo.phoneAudit == 2,
                  textController: _controller.phoneController,
                ),
                Obx(() {
                  return ImageRightLeftRow(
                    imagePath: "assets/images/settlein/checkinName.png",
                    leftText: "企业介绍",
                    leftStyle: context.t16.normal,
                    warnText: _controller.getFailDetail("intro"),
                    examineStatus: _userController.merchantInfo.introAudit == 2,
                    arrowRight: true,
                    rightStyle: context.t12.light,
                    rightText: _controller.intro.value,
                    arrowPress: () {
                      Get.toNamed<dynamic>(SettlePageKeys.introMerchant,
                              parameters: {"intro": _controller.intro.value})!
                          .then((dynamic value) {
                        if (value != null) {
                          String intro = value as String;

                          ///重新赋值
                          _controller.intro.value = intro;
                        }
                      });
                    },
                  );
                })
              ],
            ),
          ),
        ],
      ),
    );
  }

  ///获取联系人
  Widget getCharge() {
    return Container(
      padding: const EdgeInsets.only(top: 8, bottom: 8, right: 16, left: 16),
      decoration: BoxDecoration(
          color: context.color_ffffff,
          borderRadius: const BorderRadius.all(
            Radius.circular(12),
          )),
      child: Column(
        children: [
          ImageRightLeftFill(
            imagePath: "assets/images/settlein/checkinHead.png",
            leftText: "负责人姓名",
            leftStyle: context.t16.normal,
            hintStyle: context.t12.light,
            hintText: "负责人姓名",
            warnText: _controller.getFailDetail("inCharge"),
            examineStatus: _userController.merchantInfo.inchargeAudit == 2,
            textController: _controller.inChargeController,
          ),
          ImageRightLeftFill(
            imagePath: "assets/images/settlein/checkinPhone.png",
            leftText: "负责人电话",
            leftStyle: context.t16.normal,
            hintStyle: context.t12.light,
            textInputType: TextInputType.phone,
            hintText: "绑定的手机",
            warnText: _controller.getFailDetail("inChargePhone"),
            examineStatus: _userController.merchantInfo.inchargePhoneAudit == 2,
            textController: _controller.inChargePhoneController,
          )
        ],
      ),
    );
  }

  ///选择企业类型
  Widget getMerchantType() {
    return Obx(() {
      String typeName = _controller.nature.value == 1 ? "企业入驻" : '个人入驻';
      return Container(
        padding: EdgeInsets.zero,
        child: Column(
          children: [
            Container(
              padding:
                  const EdgeInsets.only(top: 8, bottom: 8, right: 16, left: 16),
              decoration: BoxDecoration(
                  color: context.color_ffffff,
                  borderRadius: const BorderRadius.all(
                    Radius.circular(12),
                  )),
              child: Column(
                children: [
                  ImageRightLeftRow(
                    imagePath: "assets/images/settlein/icon_company.png",
                    leftText: "企业类型",
                    leftStyle: context.t16.normal,
                    rightText: typeName,
                    rightStyle: context.t12.light,
                    arrowRight: true,
                    warnText: _controller.getFailDetail("nature"),
                    examineStatus:
                        _userController.merchantInfo.natureAudit == 2,
                    arrowPress: () {
                      Get.toNamed<dynamic>(SettlePageKeys.chooseMerchantType,
                              arguments: {
                            "nature": _controller.nature.value,
                            "reason": _controller.reason.value
                          })!
                          .then((dynamic value) {
                        if (value != null && value["nature"] != null) {
                          _controller.nature.value = value["nature"] as int;
                          if (value["reason"] != null) {
                            _controller.reason.value =
                                value["reason"] as String;
                          }
                        }
                      });
                    },
                  )
                ],
              ),
            ),
            const SizedBox(
              height: 12,
            ),
          ],
        ),
      );
    });
  }

  ///头像
  Widget getHeadImg() {
    return Obx(() {
      final name = _userController.merchantInfo.merchantType == "merchant"
          ? "企业头像"
          : "头像";
      return Container(
        padding: EdgeInsets.zero,
        child: Column(
          children: [
            Container(
              padding:
                  const EdgeInsets.only(top: 8, bottom: 8, right: 16, left: 16),
              decoration: BoxDecoration(
                  color: context.color_ffffff,
                  borderRadius: const BorderRadius.all(
                    Radius.circular(12),
                  )),
              child: Column(
                children: [
                  SizedBox(
                    height: 50,
                    child: Row(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            DSImage.asset(
                                "assets/images/settlein/icon_head.png",
                                width: 20,
                                height: 20),
                            const SizedBox(width: 13),
                            SizedBox(
                                width: 180,
                                child: Row(
                                  children: [
                                    Text(
                                      name,
                                      style: context.t16.normal,
                                    ),
                                    if (_controller.getFailDetail("nature") !=
                                        "")
                                      DSTouchable(
                                        onPress: () {
                                          DSDialog.show(
                                              titleText: "拒绝理由",
                                              cancelText: null,
                                              messageText: _controller
                                                  .getFailDetail("nature"),
                                              onConfirm: () {
                                                /// 直接调起支付
                                              });
                                        },
                                        child: Row(
                                          children: [
                                            const SizedBox(
                                                height: 50, width: 8),
                                            DSImage.asset(
                                              "assets/images/settlein/icon_circle_question.png",
                                              width: 14,
                                              height: 14,
                                            ),
                                            const SizedBox(width: 6),
                                            Text("查看拒绝理由",
                                                style: context.t11
                                                    .color_red(context))
                                          ],
                                        ),
                                      ),
                                    if (_userController
                                            .merchantInfo.natureAudit ==
                                        2)
                                      Text("审核中",
                                          style: context.t11.color_red(context))
                                  ],
                                ))
                          ],
                        ),
                        const Expanded(child: SizedBox()),
                        Row(
                          children: [
                            Text('上传头像', style: context.t12.light),
                            const SizedBox(width: 8),
                            SizedBox(
                              width: 40,
                              height: 50,
                              child: DSFilePicker(
                                cellWidth: 40,
                                fileList: _controller.headImg.value == ""
                                    ? []
                                    : [_controller.headImg.value],
                                callBack: (value) {
                                  if (value.isNotEmpty &&
                                      value[0].url != null) {
                                    _controller.headImg.value = value[0].url!;
                                  }
                                },
                                delBack: (index, path) {
                                  _controller.headImg.value = "";
                                },
                                addBuilder: (BuildContext context, Size size,
                                    Function action) {
                                  return DSTouchable(
                                    onPress: () {
                                      action();
                                    },
                                    child: Icon(
                                      Icons.image_outlined,
                                      size: 40,
                                      color: DSColors.black9,
                                    ),
                                  );
                                },
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 12,
            ),
          ],
        ),
      );
    });
  }

  ///企业宣传图
  Widget getImgBg() {
    return Obx(() {
      final imgs = _controller.albumBg;
      return Container(
        padding: EdgeInsets.zero,
        child: Column(
          children: [
            Container(
                padding: const EdgeInsets.only(
                    top: 8, bottom: 8, right: 16, left: 16),
                decoration: BoxDecoration(
                    color: context.color_ffffff,
                    borderRadius: const BorderRadius.all(
                      Radius.circular(12),
                    )),
                child: Column(
                  children: [
                    ImageRightLeftRow(
                      imagePath: "assets/images/settlein/checkinCategory.png",
                      leftText: "企业宣传图",
                      leftStyle: context.t16.normal,
                      warnText: _controller.getFailDetail("albumBg"),
                      examineStatus:
                          _userController.merchantInfo.albumBgAudit == 2,
                    ),
                    DSFilePicker(
                      fileType: FileType.image,
                      cellWidth: 100,
                      max: 6,
                      fileList: imgs,
                      callBack: (value) {
                        if (value.isNotEmpty) {
                          final array = <String>[];
                          for (int i = 0; i < value.length; i++) {
                            final item = value[i];
                            if (item.url != null && item.url != "") {
                              array.add(item.url ?? "");
                            }
                          }
                          _controller.albumBg = array;
                        }
                      },
                      delBack: (index, path) {
                        _controller.albumBg.removeAt(index);
                      },
                    ),
                  ],
                )),
            const SizedBox(
              height: 12,
            ),
          ],
        ),
      );
    });
  }

  ///营业执照
  Widget getDocs() {
    return Obx(() {
      String typeStr = "营业执照备案";
      if (_userController.merchantInfo.merchantType ==
          SettleTypeKeys.official) {
        typeStr = "邀请函";
      } else if (_controller.nature.value == 0) {
        typeStr = "个人身份证";
      }
      final img = _controller.identificationImg;
      return Container(
        padding: EdgeInsets.zero,
        child: Column(
          children: [
            Container(
                padding: const EdgeInsets.only(
                    top: 8, bottom: 8, right: 16, left: 16),
                decoration: BoxDecoration(
                    color: context.color_ffffff,
                    borderRadius: const BorderRadius.all(
                      Radius.circular(12),
                    )),
                child: Column(
                  children: [
                    ImageRightLeftRow(
                      imagePath:
                          "assets/images/settlein/checkinCertificate.png",
                      leftText: typeStr,
                      leftStyle: context.t16.normal,
                      warnText: _controller.getFailDetail("docs"),
                      examineStatus:
                          _userController.merchantInfo.docsAudit == 2,
                    ),
                    DSFilePicker(
                      fileType: FileType.image,
                      cellWidth: 100,
                      max: 6,
                      fileList: img,
                      callBack: (value) {
                        if (value.isNotEmpty) {
                          final array = <String>[];
                          for (int i = 0; i < value.length; i++) {
                            final item = value[i].url ?? "";
                            if (item != "") {
                              array.add(item);
                            }
                          }
                          _controller.identificationImg = array;
                        }
                      },
                      delBack: (index, path) {
                        _controller.identificationImg.removeAt(index);
                      },
                    ),
                  ],
                )),
            const SizedBox(
              height: 12,
            ),
          ],
        ),
      );
    });
  }

  ///承诺书
  Widget getCommitment() {
    return Obx(() {
      final nature = _controller.nature.value;
      if (nature == 1) {
        return Row();
      } else {
        return Container(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              Container(
                  padding: const EdgeInsets.only(
                      top: 8, bottom: 8, right: 16, left: 16),
                  decoration: BoxDecoration(
                      color: context.color_ffffff,
                      borderRadius: const BorderRadius.all(
                        Radius.circular(12),
                      )),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          DSImage.asset(
                              "assets/images/settlein/checkinIdcard.png",
                              width: 20,
                              height: 20),
                          SizedBox(width: context.wbSize.s12),
                          Text(
                            "合法经营承诺书",
                            style: context.t16.normal,
                          ),
                          const Expanded(child: SizedBox()),
                          SizedBox(
                            width: 30,
                            child: DSCheckbox(
                              mainAxisSize: MainAxisSize.min,
                              padding: EdgeInsets.zero,
                              value: _controller.commitment.value,
                              onChanged: (val) {
                                ///赋值
                                if (val != null) {
                                  _controller.commitment.value = val;
                                }
                              },
                            ),
                          ),
                          Text(
                            "已阅读并同意",
                            style: context.t12.light,
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      DSTouchable(
                          onPress: () {
                            Get.toNamed<dynamic>(SettlePageKeys.settleInWebView,
                                parameters: {
                                  "url": SettleHtmlKeys.commitmentLetter,
                                  "title": "合法经营承诺书"
                                });
                          },
                          child: SizedBox(
                            width: 327,
                            height: 123,
                            child: Stack(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    DSImage.asset(
                                        "assets/images/settlein/commitmentLetter.png",
                                        width: 327,
                                        height: 123),
                                  ],
                                ),
                                Align(
                                  alignment: Alignment.bottomCenter,
                                  child: Text(
                                    "点击查看",
                                    style: context.t14.light,
                                  ),
                                ),
                              ],
                            ),
                          )),
                    ],
                  )),
              const SizedBox(
                height: 12,
              ),
            ],
          ),
        );
      }
    });
  }
}
