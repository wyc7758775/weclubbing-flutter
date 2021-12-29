import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/pages/third_party_pay_popups.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/bindings/settle_in_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/html_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/controllers/upgrade_renew_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_can_services_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_renew_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_services_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/widges/check_right_left_bg.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/widges/image_right_left_fill.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/widges/image_right_left_row.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/widges/payment_channels.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/settle_in/bindings/settle_in_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

///
@GetXRouteGetPage(
    name: SettlePageKeys.settleInServices,
    binding: SettleInBinding,
    middlewares: [MustSignIn])

///增值服务
class SettleInServices extends StatefulWidget {
  ///
  const SettleInServices({Key? key}) : super(key: key);

  @override
  _SettleInServicesState createState() => _SettleInServicesState();
}

class _SettleInServicesState extends State<SettleInServices> {
  ///
  final _controller = Get.find<UpgradeRenewController>();

  ///
  final _addServiceListFunc = "".obs;
  final _merchantType = "merchant".obs;
  final feePayCanServicesEntity = <String, FeePayCanServicesEntity>{}.obs;

  ///价格计算
  final payList = <FeePayInfoList>[].obs;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    final addServices = Get.parameters["addServiceListFunc"] ?? "";
    if (addServices != "") {
      _addServiceListFunc(Get.parameters["addServiceListFunc"] as String);
    }
    final merchantType = Get.parameters["merchantType"] != null
        ? Get.parameters["merchantType"] as String
        : '';
    if (merchantType != "") {
      _merchantType(merchantType);

      ///如果没有这个类型就获取
      if (_controller.feePayCanServicesEntity[merchantType] == null) {
        _controller.getFeePayCanServicesEntity(merchantType);
      }

      if (_addServiceListFunc.value != "") {
        //赋初值
        final mapEntity = _controller.feeRenewListMap[merchantType] ??
            <String, FeePayCanServicesEntity>{};
        mapEntity.forEach((key, value) {
          feePayCanServicesEntity[key] = value;
        });
        final arrayEntity = _controller.feePayCanServicesEntity[merchantType] ??
            <FeePayCanServicesEntity>[];
        for (int i = 0; i < arrayEntity.length; i++) {
          final code = arrayEntity[i].code ?? "";
          if (feePayCanServicesEntity[code] != null) {
            arrayEntity[i].choose = feePayCanServicesEntity[code]!.choose;
          } else {
            arrayEntity[i].choose = false;
          }
        }
        _controller.feePayCanServicesEntity[merchantType] = arrayEntity;

        final listEntity =
            _controller.renewUpgradePayInfo[merchantType] ?? FeePayInfoEntity();
        final xList = listEntity.xList ?? <FeePayInfoList>[];
        _controller.feeServicesMap.clear();
        for (int i = 0; i < xList.length; i++) {
          _controller.feeServicesMap.add(xList[i]);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: "增值服务",
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Container(
                    padding: EdgeInsets.zero,
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            getTitleImage(),
                            Column(
                              children: [
                                const SizedBox(height: 165),
                                merchantServices(context),
                                merchantPayTypeSelect(context),
                                merchantPayServices(context),
                                getButtonImage(),
                                getProtocol(),
                                DSTouchable(
                                  onPress: () {
                                    DSDialog.show(
                                        titleText: "注销企业",
                                        messageText:
                                            "注销企业不可逆，请谨慎操作，注销后企业数据、企业相关内容将被清除！"
                                            "注意：付费入驻企业注销后入驻时间将被取消，入驻费不予退回，且不可恢复！",
                                        onConfirm: () {
                                          /// 直接调起支付
                                          _controller.logoutMerchant();
                                        });
                                  },
                                  child: SizedBox(
                                      height: 36,
                                      child: Text("企业注销",
                                          style: context.t12.light)),
                                ),
                              ],
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ));
  }

  ///背景图
  Widget getTitleImage() {
    return Obx(() {
      final merchantType = _controller.chooseMerchantType.value;
      return Container(
          padding: EdgeInsets.zero,
          child: Row(
            children: [
              if (merchantType != "")
                DSImage.asset("assets/images/settlein/add_services_bg.png",
                    width: 375, height: 240),
              if (merchantType == "") const SizedBox(width: 375, height: 240)
            ],
          ));
    });
  }

  ///已经购买分类
  Widget merchantPayTypeSelect(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),

      ///margin: const EdgeInsets.only(top: -50, bottom: 12, right: 16, left: 16),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
          color: context.color_ffffff,
          borderRadius: const BorderRadius.all(
            Radius.circular(12),
          )),
      child: Column(
        children: [
          choosePayTypeList(context),
          showPayTypeList(context),
        ],
      ),
    );
  }

  ///购买的分类列表
  Widget choosePayTypeList(BuildContext context) {
    return Obx(() {
      final list = _controller.payServiceInfoList;
      final payIndex = _controller.choosePayMerchantIndex.value;
      final widgets = <Widget>[];

      for (int i = 0; i < list.length; i++) {
        final item = list[i];
        final title = item.serviceName ?? "";
        final index = i;
        if (payIndex == i) {
          widgets.add(DSTouchable(
            onPress: () {
              _controller.choosePayMerchantIndex.value = index;
            },
            child: Column(
              children: [
                Row(
                  children: [
                    Text(title, style: context.t14.bold),
                    const SizedBox(width: 20, height: 30),
                  ],
                )
              ],
            ),
          ));
        } else {
          widgets.add(DSTouchable(
            onPress: () {
              _controller.choosePayMerchantIndex.value = index;
            },
            child: Column(
              children: [
                Row(
                  children: [
                    Text(title, style: context.t12.normal),
                    const SizedBox(width: 20, height: 30),
                  ],
                )
              ],
            ),
          ));
        }
      }
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: widgets,
        ),
      );
    });
  }

  ///购买列表战法his
  Widget showPayTypeList(BuildContext context) {
    return Obx(() {
      final payIndex = _controller.choosePayMerchantIndex.value;
      final list = _controller.payServiceInfoList;
      final widgets = <Widget>[];
      if (list.isNotEmpty) {
        final obj = list[payIndex];
        final timeCheck = obj.timeCheck ?? 0;
        if (timeCheck == 1) {
          final timeST = obj.timeST ?? 0;
          final timeET = obj.timeET ?? 0;
          final timeLT = timeET - timeST;
          final formatST = DateTime.fromMicrosecondsSinceEpoch(timeST)
              .format(format: "yyyy年MM月dd日HH:mm");
          final formatET = DateTime.fromMicrosecondsSinceEpoch(timeET)
              .format(format: "yyyy年MM月dd日HH:mm");
          final formatLT = DateTime.fromMicrosecondsSinceEpoch(timeLT)
              .format(format: "yyyy年MM月dd日HH:mm");
          if (timeST > 0) {
            widgets.add(Row(
              children: [
                Text("购买时间", style: context.t12.normal),
                const Expanded(
                    child: SizedBox(
                  height: 30,
                )),
                Text(formatST, style: context.t11.light),
              ],
            ));
          }

          if (timeET > 0) {
            widgets.add(Row(
              children: [
                Text("到期时间", style: context.t12.normal),
                const Expanded(
                    child: SizedBox(
                  height: 30,
                )),
                Text(formatET, style: context.t11.light),
              ],
            ));
          }

          if (timeLT > 0) {
            widgets.add(Row(
              children: [
                Text("剩余时间", style: context.t12.normal),
                const Expanded(
                    child: SizedBox(
                  height: 30,
                )),
                Text(formatLT, style: context.t11.light),
              ],
            ));
          }
        } else {
          final timeSum = obj.timeSum ?? 0;
          final timeUnit = obj.timeUnit ?? "";
          final timeUsed = obj.timeUsed ?? 0;
          final timeRest = obj.timeRest ?? 0;
          final timeSumStr =
              timeSum > 0 ? (timeSum as String) + timeUnit : "无限制";
          final timeUsedStr =
              timeSum > 0 ? (timeUsed as String) + timeUnit : "无限制";
          final timeRestStr =
              timeSum > 0 ? (timeRest as String) + timeUnit : "无限制";
          widgets.add(Column(
            children: [
              Row(
                children: [
                  Text("时间总数", style: context.t12.normal),
                  const Expanded(
                      child: SizedBox(
                    height: 30,
                  )),
                  Text(timeSumStr, style: context.t11.light),
                ],
              ),
              Row(
                children: [
                  Text("已使用", style: context.t12.normal),
                  const Expanded(
                      child: SizedBox(
                    height: 30,
                  )),
                  Text(timeUsedStr, style: context.t11.light),
                ],
              ),
              Row(
                children: [
                  Text("剩余时间", style: context.t12.normal),
                  const Expanded(
                      child: SizedBox(
                    height: 30,
                  )),
                  Text(timeRestStr, style: context.t11.light),
                ],
              )
            ],
          ));
        }
      }

      return SingleChildScrollView(
        child: Column(
          children: widgets,
        ),
      );
    });
  }

  ///增值服务
  Widget merchantServices(BuildContext context) {
    return Obx(() {
      final merchantType = _merchantType.value;
      final widgets = <Widget>[];
      if (merchantType != "") {
        final feeType = _controller.feePayCanServicesEntity[merchantType] ??
            <FeePayCanServicesEntity>[];
        String feeStr = "";
        if (feeType.isNotEmpty) {
          for (int i = 0; i < feeType.length; i++) {
            final item = feeType[i];

            ///有推广员费率不一样
            String fee = Util.getPriceInFen2yuan(item.fee ?? "0");
            if (_controller.promoterCode.value != "") {
              fee = Util.getPriceInFen2yuan(item.feep ?? "0");
            }
            feeStr = item.timeText != null ? fee + item.timeText! : fee;

            final buy = _controller.payServiceInfoMap[item.code] != null;
            final code = item.code ?? "";

            widgets.add(Column(
              children: [
                Stack(
                  children: [
                    CheckRightLeftBg(
                      imagePath: "assets/images/settlein/valueAddBg.png",
                      check: item.choose,
                      height: 40,
                      leftText: feeStr,
                      leftStyle: context.t11.normal,
                      rightText: item.name,
                      rightStyle: context.t11.normal,
                      checkCallback: (bool value) {
                        feeType[i].choose = value;
                        if (value) {
                          feePayCanServicesEntity[code] = item;
                          feePayCanServicesEntity[code]!.choose = true;
                        } else {
                          if (feePayCanServicesEntity[code] != null) {
                            feePayCanServicesEntity.remove(code);
                          }
                        }
                        _controller.dealFeed(item, code, value);
                      },
                    ),
                    if (buy)
                      Positioned(
                          left: 210,
                          top: 5,
                          child: DSImage.asset(
                              "assets/images/settlein/icon_had.png",
                              width: 30,
                              height: 30))
                  ],
                ),
                const SizedBox(height: 8)
              ],
            ));
          }
        }
      }

      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),

        ///margin: const EdgeInsets.only(top: -50, bottom: 12, right: 16, left: 16),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
            color: context.color_ffffff,
            borderRadius: const BorderRadius.all(
              Radius.circular(12),
            )),
        child: Column(
          children: [
            DSTouchable(
              child: ImageRightLeftRow(
                height: 30,
                leftStyle: context.t14.bold,
                leftText: "增值服务",
              ),
            ),
            Column(
              children: widgets,
            ),
            const SizedBox(
              height: 8,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [Text("*可同时选择多个增值服务包", style: context.t11.light)],
            )
          ],
        ),
      );
    });
  }

  ///资费
  Widget merchantPayServices(BuildContext context) {
    return Obx(() {
      final widgetArray = <Widget>[];
      final list = _controller.feeServicesMap;
      int total = 0;
      if (list != null) {
        for (var i = 0; i < list.length; i++) {
          final item = list[i];
          final name = item.name ?? "";
          final fee = item.fee ?? "0";
          final text = item.text ?? "";
          widgetArray.add(ImageRightLeftRow(
            height: 36,
            rightText: Util.getPriceInFen2yuan(fee) + text,
            rightStyle: context.t11.light,
            leftText: name,
            leftStyle: context.t12.normal,
          ));
          total += int.parse(fee);
        }
      }

      widgetArray.add(ImageRightLeftRow(
        height: 40,
        paddingLeft: 0,
        paddingRight: 0,
        imagePath: "assets/images/settlein/icon_price.png",
        leftStyle: context.t16.normal,
        rightStyle: context.t12.light,
        leftText: "总计",
        rightText: "￥${Util.getPriceInFen2yuan(total.toString())}",
      ));
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),

        ///margin: const EdgeInsets.only(top: -50, bottom: 12, right: 16, left: 16),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
            color: context.color_ffffff,
            borderRadius: const BorderRadius.all(
              Radius.circular(12),
            )),
        child: Column(
          children: [
            if (_addServiceListFunc.value == "")
              Column(
                children: [
                  ImageRightLeftRow(
                    height: 30,
                    leftStyle: context.t14.bold,
                    leftText: "企业信息",
                    rightText: "",
                  ),
                  Obx(() {
                    final promoterCode = _controller.promoterCode.value;
                    return Column(
                      children: [
                        if (promoterCode == "")
                          ImageRightLeftFill(
                              paddingLeft: 0,
                              paddingRight: 0,
                              imagePath:
                                  "assets/images/settlein/channelReferees.png",
                              textController: _controller.promoterController,
                              leftText: "推广人编码",
                              leftStyle: context.t16.normal,
                              hintStyle: context.t12.light,
                              textInputType: TextInputType.visiblePassword,
                              hintText: "您的推邀请码"),
                        if (promoterCode != "")
                          ImageRightLeftRow(
                            paddingLeft: 0,
                            paddingRight: 0,
                            imagePath:
                                "assets/images/settlein/channelReferees.png",
                            leftText: "推广人编码",
                            leftStyle: context.t16.normal,
                            rightText: promoterCode,
                            rightStyle: context.t12.light,
                          ),
                      ],
                    );
                  }),
                  ImageRightLeftRow(
                    paddingLeft: 0,
                    paddingRight: 0,
                    imagePath: "assets/images/settlein/pastDuePay.png",
                    leftStyle: context.t16.normal,
                    leftText: "使用充值券",
                    rightText: "",
                    arrowRight: true,
                    arrowPress: () {
                      final list = _controller.feeServicesMap;
                      Get.toNamed<dynamic>(
                        SettlePageKeys.inputMerchantCoupon,
                        parameters: {
                          "ticketCode": _controller.ticketCode.value
                        },
                        arguments: list,
                      )!
                          .then((dynamic value) {
                        final services = value as List<FeePayServicesEntity>;
                        final feeServices = _controller.feePayServicesList[
                                _controller.chooseMerchantType.value] ??
                            <FeePayServicesEntity>[];
                        feeServices.clear();
                        for (int i = 0; i < services.length; i++) {
                          final item = services[i];
                          if (item.code != null) {
                            final code = item.code as String;
                            if (code.contains(".year") ||
                                code.contains(".quarter") ||
                                code.contains(".month")) {
                              _controller.ticketCode.value =
                                  item.ticketCode ?? "";
                            } else {
                              feeServices.add(item);
                            }
                          }
                        }
                        _controller.getRenewUpgradePayInfo();
                      });
                    },
                  ),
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
                      } else if (_controller.selectPayType.value ==
                          'stepDeposit') {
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
                        if (_controller.selectPayType.value ==
                                'stepOnlineOnce' ||
                            _controller.selectPayType.value == 'stepOnlineMore')
                          const ThirdPartyPayPopups(),
                        if (_controller.selectPayType.value ==
                                'stepOfflineOnce' ||
                            _controller.selectPayType.value == 'stepDeposit')
                          SizedBox(
                            height: 26,
                            child: Text("请在7日内完成转账",
                                style: context.t12.color_red(context)),
                          )
                      ],
                    );
                  }),
                  const SizedBox(height: 8),
                  lineView(),
                  const SizedBox(height: 8),
                ],
              ),
            ImageRightLeftRow(
              height: 30,
              leftStyle: context.t14.bold,
              leftText: "缴费信息",
              rightText: "",
            ),
            Column(
              children: widgetArray,
            ),
          ],
        ),
      );
    });
  }

  ///选择支付类型
  void showPayWay() {
    final info = _controller.renewUpgradePayInfo;
    final merchantType = _controller.chooseMerchantType.value;
    if (merchantType != "" && info[merchantType] != null) {
      final res = PaymentChannels(
        callback: (String value) {
          if (value != "") {
            _controller.selectPayType.value = value;
          }
        },
        stepDeposit: info[merchantType]!.stepDeposit ?? 0,
        stepOnlineOnce: info[merchantType]!.stepOnlineOnce ?? 0,
        stepOfflineOnce: info[merchantType]!.stepOfflineOnce ?? 0,
        stepOnlineMore: info[merchantType]!.stepOnlineMore ?? 0,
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

  ///按钮图片
  Widget getButtonImage() {
    return Obx(() {
      final merchantType = _controller.chooseMerchantType.value;
      String str = "立即续费增值服务";
      if (_addServiceListFunc.value != "") {
        str = "确定";
      } else if (_controller.payServiceInfoMap.isEmpty) {
        str = "立即开通增值服务";
      } else {
        str = "立即续费增值服务";
      }
      return DSTouchable(
        onPress: () {
          if (_addServiceListFunc.value != "") {
            ///回传回去,先去掉原来的值
            final mapEntity = _controller.feeRenewListMap[merchantType] ??
                <String, FeePayCanServicesEntity>{};
            mapEntity.forEach((key, value) {
              final map = feePayCanServicesEntity[key];
              if (map != null) {
                final choose = map.choose ?? false;
                _controller.selectService(merchantType, key, choose);
              } else {
                _controller.selectService(merchantType, key, false);
              }
            });

            _controller.feeRenewListMap[merchantType] = feePayCanServicesEntity;
            feePayCanServicesEntity.forEach((key, value) {
              final choose = value.choose ?? false;
              _controller.selectService(merchantType, key, choose);
            });
            _controller.getRenewUpgradePayInfo();
            Get.back<dynamic>();
          } else {
            _controller.submitServices();
          }
        },
        child: Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                    "assets/images/settlein/btn_services_pay_bg.png"),
                fit: BoxFit.contain,
              ),
            ),
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [Text(str, style: context.t16.color_ffffff(context))],
            )),
      );
    });
  }

  /// 线
  Widget lineView() {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: 1,
      color: DSColors.color_E5,
    );
  }

  Widget getProtocol() {
    return Obx(() {
      final choose = _controller.agreement.value;
      return DSTouchable(
          onPress: () {
            _controller.agreement(!choose);
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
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
              Text("同意", style: context.t12.normal),
              DSTouchable(
                onPress: () {
                  Get.toNamed<dynamic>(SettlePageKeys.settleInWebView,
                      parameters: {
                        "url": SettleHtmlKeys.merchantServices,
                        "title": "掌创人生工具包服务协议"
                      });
                },
                child: Text("《掌创人生工具包服务协议》",
                    style: context.t12.color_primary(context)),
              ),
            ],
          ));
    });
  }
}
