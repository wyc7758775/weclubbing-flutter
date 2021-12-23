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
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/settle_in/bindings/settle_in_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

///
@GetXRouteGetPage(
    name: SettlePageKeys.settleInUpgrade,
    binding: SettleInBinding,
    middlewares: [MustSignIn])

///续费升级
class UpgradeRenew extends StatefulWidget {
  ///
  const UpgradeRenew({Key? key}) : super(key: key);

  @override
  _UpgradeRenewState createState() => _UpgradeRenewState();
}

class _UpgradeRenewState extends State<UpgradeRenew> {
  ///
  final _controller = Get.find<UpgradeRenewController>();
  final _userController = Get.find<UserController>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final merchantType = _controller.chooseMerchantType.value;
      final ownType = _userController.merchantInfo.merchantType;
      final title = merchantType != ownType ? "升级" : "续费";
      return PageWidget(
          titleLabel: title,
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
                                  merchantTypeSelect(context),
                                  merchantPayTypeSelect(context),
                                  merchantServices(context),
                                  merchantPayServices(context),
                                  getButtonImage(),
                                  getProtocol(),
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
    });
  }

  ///企业续费选择页面
  Widget merchantTypeSelect(BuildContext context) {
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
          chooseTypeList(context),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text("获得服务功能", style: context.t12.black),
              const Expanded(
                  child: SizedBox(
                height: 40,
              )),
              Text("全部专享功能", style: context.t11.light),
            ],
          ),
          showTypeList(context),
        ],
      ),
    );
  }

  ///类型选择列表
  Widget chooseTypeList(BuildContext context) {
    return Obx(() {
      final list = _controller.feeRenewList;
      String merchantType = "";
      final widgets = <Widget>[];
      if (_controller.chooseMerchantType.value == "") {
        if (list.isNotEmpty) {
          merchantType = list[0].merchantType!;
        }
      } else {
        merchantType = _controller.chooseMerchantType.value;
      }

      for (int i = 0; i < list.length; i++) {
        final item = list[i];
        final title = item.title ?? "";
        if (merchantType == item.merchantType) {
          widgets.add(DSTouchable(
            onPress: () {
              _controller.getResidentInfo(item.merchantType);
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
              _controller.getResidentInfo(item.merchantType);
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

  ///类型展示列表
  Widget showTypeList(BuildContext context) {
    return Obx(() {
      final list = _controller.feeRenewList;
      final resident = _controller.residentFunctionFilter;
      String merchantType = "";
      final widgets = <Widget>[];
      if (_controller.chooseMerchantType.value == "") {
        if (list.isNotEmpty) {
          merchantType = list[0].merchantType!;
        }
      } else {
        merchantType = _controller.chooseMerchantType.value;
      }
      final obj = resident[merchantType];
      if (obj != null) {
        final listShow = obj.xList ?? [];
        final length = listShow.length;
        int num = 0;
        for (int i = 0; i < listShow.length; i++) {
          final item = listShow[i];
          final title = item.title ?? "";
          final image = item.icon ?? "";
          final count = item.countCate ?? 0;
          final isNew = item.isNew ?? false;
          if (length > 4 && i > 2) {
            num++;
          } else {
            widgets.add(Row(
              children: [
                DSImage.network(image, width: 16, height: 16),
                const SizedBox(width: 8),
                Text(title, style: context.t12.normal),
                if (isNew == true)
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                        color: context.color_red,
                        borderRadius: BorderRadius.circular(8.0)),
                    child: Text(
                      "New",
                      style: context.t11.color_ffffff(context),
                    ),
                  ),
                const Expanded(
                    child: SizedBox(
                  height: 30,
                )),
                Text("$count项新功能", style: context.t11.light),
              ],
            ));
          }
        }
        if (num > 0) {
          widgets.add(Row(
            children: [
              DSImage.asset("assets/images/settlein/more.png",
                  width: 16, height: 16),
              const SizedBox(width: 8),
              Text("其他功能", style: context.t12.normal),
              const Expanded(
                  child: SizedBox(
                height: 30,
              )),
              Text("$num项新功能", style: context.t11.light),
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

  ///背景图
  Widget getTitleImage() {
    return Obx(() {
      final merchantType = _controller.chooseMerchantType.value;
      return Container(
          padding: EdgeInsets.zero,
          child: Row(
            children: [
              if (merchantType != "")
                DSImage.network(
                    "https://oss.vicpalm.com/static/weclubbing/checkin/img/" +
                        merchantType +
                        "/upgrade_header.png",
                    width: 375,
                    height: 240),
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
      final merchantType = _controller.chooseMerchantType.value;
      final widgets = <Widget>[];
      if (merchantType != "") {
        final feeType = _controller.feeRenewListMap[merchantType] ??
            <String, FeePayCanServicesEntity>{};
        String feeStr = "";

        feeType.forEach((key, value) {
          final item = value;
          //final fee = Util.getPriceInFen2yuan(item.fee ?? "0");
          ///有推广员费率不一样
          String fee = Util.getPriceInFen2yuan(item.fee ?? "0");
          if (_controller.promoterCode.value != "") {
            fee = Util.getPriceInFen2yuan(item.feep ?? "0");
          }
          feeStr = item.timeText != null ? fee + item.timeText! : fee;
          feeStr = item.timeText != null ? fee + item.timeText! : fee;
          widgets.add(Column(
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
                  final code = item.code ?? "";
                  _controller.selectService(merchantType, code, value);
                  //_controller.getRenewUpgradePayInfo();
                },
              ),
              const SizedBox(height: 8),
            ],
          ));
        });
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
            ImageRightLeftRow(
              height: 30,
              rightStyle: context.t11.light,
              rightText: "详情",
              leftStyle: context.t14.bold,
              leftText: "增值服务",
              arrowRight: true,
              arrowPress: () {
                Get.toNamed<dynamic>(SettlePageKeys.settleInServices,
                    parameters: {
                      "addServiceListFunc": "addServiceListFunc",
                      "merchantType": _controller.chooseMerchantType.value
                    });
              },
            ),
            Column(
              children: widgets,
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
      final merchantType = _controller.chooseMerchantType.value;
      final list = merchantType != "" &&
              _controller.renewUpgradePayInfo[merchantType] != null
          ? _controller.renewUpgradePayInfo[merchantType]!.xList
          : <FeePayInfoList>[];
      int total = 0;
      if (list != null) {
        for (var i = 0; i < list.length; i++) {
          final item = list[i];
          final name = item.name ?? "";
          final fee = item.fee ?? "0";
          final text = item.text ?? "";
          total += int.parse(fee);
          widgetArray.add(ImageRightLeftRow(
            height: 36,
            rightText: Util.getPriceInFen2yuan(fee) + text,
            rightStyle: context.t11.light,
            leftText: name,
            leftStyle: context.t12.normal,
          ));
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
                        imagePath: "assets/images/settlein/channelReferees.png",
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
                      imagePath: "assets/images/settlein/channelReferees.png",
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
                final merchantType = _controller.chooseMerchantType.value;
                final list = merchantType != "" &&
                        _controller.renewUpgradePayInfo[merchantType] != null
                    ? _controller.renewUpgradePayInfo[merchantType]!.xList
                    : <FeePayInfoList>[];
                Get.toNamed<dynamic>(
                  SettlePageKeys.inputMerchantCoupon,
                  parameters: {"ticketCode": _controller.ticketCode.value},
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
                        _controller.ticketCode.value = item.ticketCode ?? "";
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
            const SizedBox(height: 8),
            lineView(),
            const SizedBox(height: 8),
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
      final ownType = _userController.merchantInfo.merchantType;
      return Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              if (merchantType != "" &&
                  ownType != "" &&
                  merchantType == ownType)
                DSTouchable(
                    onPress: () {
                      //提交
                      _controller.submit();
                    },
                    child: DSImage.network(
                        "https://oss.vicpalm.com/static/weclubbing/checkin/img/" +
                            merchantType +
                            "/renew.png",
                        width: 343,
                        height: 44)),
              if (merchantType != ownType)
                DSTouchable(
                    onPress: () {
                      //提交
                      _controller.submit();
                    },
                    child: DSImage.network(
                        "https://oss.vicpalm.com/static/weclubbing/checkin/img/" +
                            merchantType +
                            "/ruzhu.png",
                        width: 343,
                        height: 44))
            ],
          ));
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
