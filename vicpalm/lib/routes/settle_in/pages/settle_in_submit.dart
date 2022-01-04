import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/pages/third_party_pay_popups.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/bindings/settle_in_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/html_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/settle_key.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/controllers/settle_in_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_services_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/widges/image_right_left_fill.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/widges/image_right_left_row.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/widges/payment_channels.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/widges/quick_map_address.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/widges/services_selected.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/settle_in/bindings/settle_in_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

@GetXRouteGetPage(
    name: SettlePageKeys.settleInSubmit,
    binding: SettleInBinding,
    middlewares: [MustSignIn])

///入驻提交页面
class SettleInSubmit extends StatefulWidget {
  /// 构造
  const SettleInSubmit({Key? key}) : super(key: key);

  @override
  _SettleInSubmitState createState() => _SettleInSubmitState();
}

class _SettleInSubmitState extends State<SettleInSubmit> {
  /// 初始化控制器
  final _controller = Get.find<SettleInController>();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final title = _controller.settleTitle;
    final merchantType = _controller.checkInType;
    final widget = merchantType == SettleTypeKeys.personal365
        ? get365()
        : getMerchant(merchantType);
    return PageWidget(
        titleLabel: title,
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
                        getTitleImage(),
                        const SizedBox(
                          height: 12,
                        ),
                        widget,
                        const SizedBox(
                          height: 12,
                        ),
                        const QuickMapAddress(),
                        const SizedBox(
                          height: 12,
                        ),
                        getPayType(merchantType),
                        const SizedBox(
                          height: 12,
                        ),
                        if (merchantType != SettleTypeKeys.official)
                          Column(
                            children: [
                              getPayCount(),
                              const SizedBox(
                                height: 12,
                              ),
                            ],
                          ),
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

  ///入驻图片
  Widget getTitleImage() {
    final merchantType = _controller.checkInType;
    return Container(
        padding: EdgeInsets.zero,
        child: Row(
          children: [
            if (merchantType != "")
              DSImage.network(
                  "https://oss.vicpalm.com/static/weclubbing/checkin/img/" +
                      merchantType +
                      "/flow.png",
                  width: 359,
                  height: 176),
          ],
        ));
  }

  ///按钮图片
  Widget getButtonImage() {
    final merchantType = _controller.checkInType;
    return Container(
        padding: const EdgeInsets.only(left: 8, right: 8),
        child: Column(
          children: [
            Row(
              children: [
                if (merchantType != "")
                  DSTouchable(
                      onPress: () {
                        //提交
                        _controller.submit();
                      },
                      child: DSImage.network(
                          "https://oss.vicpalm.com/static/weclubbing/checkin/img/" +
                              merchantType +
                              "/btn.png",
                          width: 343,
                          height: 44)),
              ],
            ),
            const SizedBox(
              height: 12,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                getProtocol(),
              ],
            )
          ],
        ));
  }

  ///支付计算
  Widget getPayCount() {
    return Container(
        padding: const EdgeInsets.only(left: 16, right: 16),
        decoration: BoxDecoration(
            color: DSColors.white, borderRadius: BorderRadius.circular(12.0)),
        alignment: Alignment.center,
        child: Obx(() {
          final widgetArray = <Widget>[];

          widgetArray.add(ImageRightLeftRow(
            paddingLeft: 0,
            paddingRight: 0,
            leftStyle: context.t14.normal,
            rightStyle: context.t12.light,
            leftText: "入驻金额",
            rightText: "优惠卷码",
            arrowRight: true,
            arrowPress: () {
              Get.toNamed<dynamic>(
                SettlePageKeys.inputMerchantCoupon,
                parameters: {"ticketCode": _controller.ticketCode.value},
                arguments: _controller.feedPayInfo.xList,
              )!
                  .then((dynamic value) {
                //刷新费率
                // if (value["ticketCode"] != null) {
                //   _controller.ticketCode.value = value["ticketCode"] as String;
                // }
                //
                // if (value["services"] != null) {
                //   final services =
                //       value["services"] as List<FeePayServicesEntity>;
                // }
                final services = value as List<FeePayServicesEntity>;
                _controller.couponArray.clear();
                for (int i = 0; i < services.length; i++) {
                  final item = services[i];
                  if (item.code != null) {
                    final code = item.code as String;
                    if (code.contains(".year") ||
                        code.contains(".quarter") ||
                        code.contains(".month")) {
                      _controller.ticketCode.value = item.ticketCode ?? "";
                    } else {
                      _controller.couponArray.add(item);
                    }
                  }
                }

                _controller.getFeeInfo(_controller.promoterCode.value,
                    _controller.ticketCode.value, _controller.couponArray);
              });
            },
          ));

          final list = _controller.feedPayInfo.xList;
          int total = 0;
          if (list != null) {
            for (var i = 0; i < list.length; i++) {
              final item = list[i];
              final name = item.name ?? "";
              final fee = item.fee ?? "0";
              final text = item.text ?? "";
              total += int.parse(fee);
              widgetArray.add(ImageRightLeftRow(
                rightText: Util.getPriceInFen2yuan(fee) + text,
                rightStyle: context.t11.light,
                leftText: name,
                leftStyle: context.t12.normal,
              ));
            }
          }

          widgetArray.add(DSTouchable(
            onPress: () {
              ///编辑入驻项
              showServices();
            },
            child: Container(
              height: 30,
              decoration: BoxDecoration(
                  border: Border.all(width: 1, color: context.color_abb1b8),
                  borderRadius: BorderRadius.circular(20.0)),
              padding: const EdgeInsets.only(left: 12, right: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  DSImage.asset("assets/images/settlein/icon_name.png",
                      width: 16, height: 16),
                  const SizedBox(width: 4),
                  Text("修改增值服务项", style: context.t12.color_abb1b8(context))
                ],
              ),
            ),
          ));

          widgetArray.add(ImageRightLeftRow(
            paddingLeft: 0,
            paddingRight: 0,
            imagePath: "assets/images/settlein/icon_price.png",
            leftStyle: context.t16.normal,
            rightStyle: context.t12.light,
            leftText: "总计",
            rightText: "￥${Util.getPriceInFen2yuan(total.toString())}",
          ));

          return Column(children: widgetArray);
        }));
  }

  /// 支付方式
  Widget getPayType(String merchantType) {
    return Container(
      padding: const EdgeInsets.only(left: 16, right: 16),
      decoration: BoxDecoration(
          color: DSColors.white, borderRadius: BorderRadius.circular(12.0)),
      alignment: Alignment.center,
      child: Column(
        children: [
          ImageRightLeftFill(
              paddingLeft: 0,
              paddingRight: 0,
              imagePath: "assets/images/settlein/channelReferees.png",
              textController: _controller.promoterController,
              leftText: "邀请码",
              leftStyle: context.t16.normal,
              hintStyle: context.t12.light,
              textInputType: TextInputType.visiblePassword,
              onChanged: (String val) {
                _controller.promoterCode(val);
                _controller.getFeeInfo(
                    val, _controller.ticketCode.value, _controller.couponArray);
              },
              hintText: "您的推邀请码"),
          if (merchantType != SettleTypeKeys.official)
            Obx(() {
              String payWayStr = "";
              if (_controller.selectPayType.value != "") {
                if (_controller.selectPayType.value == 'stepOnlineOnce') {
                  payWayStr = '单次缴纳';
                } else if (_controller.selectPayType.value ==
                    'stepOnlineMore') {
                  payWayStr = '分次缴纳';
                } else if (_controller.selectPayType.value ==
                    'stepOfflineOnce') {
                  payWayStr = '对公转账';
                } else if (_controller.selectPayType.value == 'stepDeposit') {
                  payWayStr = '优先定金';
                }
              }
              return Column(
                children: [
                  ImageRightLeftRow(
                    paddingLeft: 0,
                    paddingRight: 0,
                    imagePath: "assets/images/settlein/icon_payment.png",
                    leftText: "缴费途径",
                    leftStyle: context.t16.normal,
                    rightText: payWayStr,
                    rightStyle: context.t12.light,
                    arrowRight: true,
                    arrowPress: () {
                      showPayWay();
                    },
                  ),
                  if (_controller.selectPayType.value == 'stepOnlineOnce' ||
                      _controller.selectPayType.value == 'stepOnlineMore')
                    const ThirdPartyPayPopups(),
                  if (_controller.selectPayType.value == 'stepOfflineOnce' ||
                      _controller.selectPayType.value == 'stepDeposit')
                    SizedBox(
                      height: 26,
                      child: Text("请在7日内完成转账",
                          style: context.t12.color_red(context)),
                    )
                ],
              );
            }),
        ],
      ),
    );
  }

  ///选择支付类型
  void showPayWay() {
    final res = PaymentChannels(
      callback: (String value) {
        if (value != "") {
          _controller.selectPayType.value = value;
        }
      },
      stepDeposit: _controller.feedPayInfo.stepDeposit ?? 0,
      stepOnlineOnce: _controller.feedPayInfo.stepOnlineOnce ?? 0,
      stepOfflineOnce: _controller.feedPayInfo.stepOfflineOnce ?? 0,
      stepOnlineMore: _controller.feedPayInfo.stepOnlineMore ?? 0,
    );
    showMaterialModalBottomSheet<dynamic>(
      context: context,
      enableDrag: false,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return res;
      },
    );
  }

  ///修改增值服务
  void showServices() {
    final list = _controller.feedPayInfo.services;
    if (list != null) {
      final res = ServicesSelected(
        callback: (List<FeePayInfoServices>? value) {
          final array = <FeePayServicesEntity>[];
          if (value != null) {
            for (var i = 0; i < value.length; i++) {
              if (value[i].choose != null && value[i].choose == true) {
                final entity = FeePayServicesEntity();
                entity.ticketCode = value[i].ticketCode;
                entity.code = value[i].code;
                array.add(entity);
              }
            }
            _controller.couponArray = array;
            //刷新费率
            _controller.getFeeInfo(_controller.promoterCode.value,
                _controller.ticketCode.value, array);
          }
        },
        services: list,
        merchantType: _controller.chooseItem.merchantType ?? "",
      );
      showMaterialModalBottomSheet<dynamic>(
        context: context,
        enableDrag: false,
        backgroundColor: Colors.transparent,
        builder: (BuildContext context) {
          return res;
        },
      );
    }
  }

  ///智能名片
  Widget get365() {
    return Container(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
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
                          DSImage.asset("assets/images/settlein/icon_head.png",
                              width: 20, height: 20),
                          const SizedBox(width: 13),
                          SizedBox(
                            width: 100,
                            child: Text(
                              "头像",
                              style: context.t16.normal,
                            ),
                          )
                        ],
                      ),
                      const Expanded(child: SizedBox()),
                      Row(
                        children: [
                          Text('上传头像', style: context.t12.light),
                          SizedBox(
                            width: 33,
                            height: 33,
                            child: DSFilePicker(
                              cellWidth: 33,
                              fileList: _controller.headImg.value == ""
                                  ? []
                                  : [_controller.headImg.value],
                              callBack: (value) {
                                if (value.isNotEmpty && value[0].url != null) {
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
                                    size: 33,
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
                ImageRightLeftFill(
                    paddingLeft: 0,
                    paddingRight: 0,
                    imagePath: "assets/images/settlein/icon_name.png",
                    textController: _controller.nickNameController,
                    leftText: "姓名",
                    leftStyle: context.t16.normal,
                    hintStyle: context.t12.light,
                    hintText: "您的姓名"),
                ImageRightLeftFill(
                    paddingLeft: 0,
                    paddingRight: 0,
                    imagePath: "assets/images/settlein/checkinPhone.png",
                    textController: _controller.phoneController,
                    leftText: "电话",
                    leftStyle: context.t16.normal,
                    hintStyle: context.t12.light,
                    textInputType: TextInputType.phone,
                    hintText: "您的电话"),
                ImageRightLeftFill(
                    paddingLeft: 0,
                    paddingRight: 0,
                    imagePath: "assets/images/settlein/icon_wx.png",
                    textController: _controller.wechatController,
                    leftText: "微信",
                    leftStyle: context.t16.normal,
                    hintStyle: context.t12.light,
                    hintText: "您的微信号"),
                ImageRightLeftFill(
                    paddingLeft: 0,
                    paddingRight: 0,
                    imagePath: "assets/images/settlein/icon_company.png",
                    textController: _controller.companyController,
                    leftText: "公司",
                    leftStyle: context.t16.normal,
                    hintStyle: context.t12.light,
                    hintText: "您的公司名"),
                ImageRightLeftFill(
                    paddingLeft: 0,
                    paddingRight: 0,
                    imagePath: "assets/images/settlein/icon_position.png",
                    textController: _controller.positionController,
                    leftText: "职位",
                    leftStyle: context.t16.normal,
                    hintStyle: context.t12.light,
                    hintText: "您的职位"),
                ImageRightLeftRow(
                  paddingLeft: 0,
                  paddingRight: 0,
                  imagePath: "assets/images/settlein/icon_soft.png",
                  leftStyle: context.t16.normal,
                  rightStyle: context.t12.light,
                  leftText: "行业分类",
                  rightText: _controller.tagName.value,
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
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  ///普通企业
  Widget getMerchant(String type) {
    return Container(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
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
                    leftText: type != SettleTypeKeys.official ? "企业名称" : "名称",
                    leftStyle: context.t16.normal,
                    arrowRight: true,
                    rightText: _controller.merchantName.value,
                    rightStyle: context.t12.light,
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
                    leftText: type != SettleTypeKeys.official ? "经营范围" : "类型",
                    leftStyle: context.t16.normal,
                    rightText: _controller.tagName.value,
                    rightStyle: context.t12.light,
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
                  textController: _controller.phoneController,
                )
              ],
            ),
          ),
          const SizedBox(
            height: 12,
          ),
          Container(
            padding: const EdgeInsets.all(16),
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
                  textController: _controller.inChargeController,
                ),
                ImageRightLeftFill(
                  imagePath: "assets/images/settlein/checkinPhone.png",
                  leftText: "负责人电话",
                  leftStyle: context.t16.normal,
                  hintStyle: context.t12.light,
                  textInputType: TextInputType.phone,
                  hintText: "绑定的手机",
                  textController: _controller.inChargePhoneController,
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  ///普通企业入驻
  Widget getOfficial() {
    return Container(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          ImageRightLeftFill(
            textController: _controller.nickNameController,
          )
        ],
      ),
    );
  }

  Widget getProtocol() {
    return Obx(() {
      final choose = _controller.agreement.value;
      final protocol = _controller.feedPayInfo.protocol ?? "";
      final services = _controller.servicesSelected.isNotEmpty;
      return DSTouchable(
          onPress: () {
            _controller.agreement(!choose);
          },
          child: Column(
            children: [
              Row(
                children: [
                  const SizedBox(height: 50),
                  if (choose)
                    DSImage.asset(
                      "assets/images/settlein/icon_checkbox.png",
                      width: 18,
                      height: 18,
                    ),
                  if (!choose)
                    DSImage.asset(
                      "assets/images/settlein/icon_checkbox_e.png",
                      width: 18,
                      height: 18,
                    ),
                  const SizedBox(width: 8),
                  Text("同意", style: context.t12.light),
                  if (services)
                    DSTouchable(
                      onPress: () {
                        Get.toNamed<dynamic>(SettlePageKeys.settleInWebView,
                            parameters: {
                              "url": SettleHtmlKeys.merchantServices,
                              "title": "掌创人生工具包服务协议"
                            });
                      },
                      child: Text("《掌创人生工具包服务协议》、",
                          style: context.t12.color_primary(context)),
                    ),
                  DSTouchable(
                      onPress: () {
                        Get.toNamed<dynamic>(SettlePageKeys.settleInWebView,
                            parameters: {
                              "url": SettleHtmlKeys.merchantServices,
                              "title": "企业入驻协议"
                            });
                      },
                      child: Text("《企业入驻协议》",
                          style: context.t12.color_primary(context))),
                  if (protocol != "" && !services)
                    DSTouchable(
                      onPress: () {
                        Get.toNamed<dynamic>(SettlePageKeys.settleInWebView,
                            parameters: {"url": protocol, "title": "购买合同协议"});
                      },
                      child: Text("、《购买合同协议》",
                          style: context.t12.color_primary(context)),
                    ),
                ],
              ),
              if (protocol != "" && services)
                DSTouchable(
                  onPress: () {
                    Get.toNamed<dynamic>(SettlePageKeys.settleInWebView,
                        parameters: {"url": protocol, "title": "购买合同协议"});
                  },
                  child: Text("、《购买合同协议》",
                      style: context.t12.color_primary(context)),
                ),
            ],
          ));
    });
  }
}
