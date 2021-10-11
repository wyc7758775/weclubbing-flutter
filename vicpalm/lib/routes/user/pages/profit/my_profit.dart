import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_map.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/profit_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';

@GetXRouteGetPage(name: UserPageKeys.myProfit, binding: ProfitBinding)

/// 我的收益
class MyProfit extends StatefulWidget {
  ///
  const MyProfit({Key? key}) : super(key: key);

  @override
  _MyProfitState createState() => _MyProfitState();
}

class _MyProfitState extends State<MyProfit> {
  final controller = Get.find<ProfitController>();

  List<String> imageList = [
    CardCommon.squareImage,
    "https://c-ssl.duitang.com/uploads/item/201511/08/20151108224132_tmFsd.png",
  ];

  /// 刷新
  Future<bool> refresh() async {
    await Future.wait([
      controller.getUserMoney(),
      controller.getUserIDState(),
    ]);

    return true;
  }

  @override
  void initState() {
    super.initState();

    Future.delayed(Duration.zero, () {
      refresh();
    });
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "我的收益",
      body: EasyRefresh(
        onRefresh: refresh,
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Container(color: Colors.blue, child: const MerchantMap()),
              Row(
                children: [
                  Text("hahahahaha"),
                  Expanded(
                    // child: DSFilePicker(
                    //   fileList: imageList,
                    //   max: 4,
                    //   callBack: (List<String> images) {
                    //     imageList = images;
                    //   },
                    // ),
                    child: DSFilePicker(
                      fileType: FileType.image,
                      cellWidth: 200,
                    ),
                  )
                ],
              ),
              getPanel(),
              getAction(),
            ],
          ),
        ),
      ),
    );
  }

  ///
  Widget getPanel() {
    final titles = ["未审核金额", "未到账金额", "我的银行卡"];
    return Container(
      padding: const EdgeInsets.only(top: 20),
      margin: const EdgeInsets.only(bottom: 10),
      color: DSColors.white,
      child: Column(
        children: [
          AspectRatio(
            aspectRatio: 315 / 165,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(12)),
                gradient: const LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Color(0xff397bfc),
                    Color(0xff40d0ff),
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: DSColors.color_EE,
                    offset: const Offset(0, 5),
                    blurRadius: 5,
                    spreadRadius: 3,
                  )
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 30,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      border: Border(
                          bottom: BorderSide(
                              color: DSColors.white.withOpacity(0.5))),
                    ),
                    child: DSTouchable(
                      onPress: toMoneyHelp,
                      child: Row(
                        children: [
                          Expanded(
                            child: DSText(
                              data: "可提现金额(元)",
                              style: TextStyle(
                                  color: DSColors.white, fontSize: 10),
                            ),
                          ),
                          Icon(
                            Icons.help_outline,
                            color: DSColors.white,
                            size: 15,
                          ),
                          DSText(
                            data: "金额问题",
                            style:
                                TextStyle(fontSize: 10, color: DSColors.white),
                          )
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                      child: Container(
                    alignment: Alignment.center,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Obx(() => DSText(
                              data: Util.getPriceInFen2yuan(controller
                                  .settlementEntity.waiting
                                  .toString()),
                              style: TextStyle(
                                  color: DSColors.white,
                                  fontSize: 50,
                                  fontWeight: FontWeight.bold),
                            )),
                        const SizedBox(
                          height: 20,
                        ),
                        Row(
                          children: [
                            Expanded(child: Container()),
                            Expanded(
                                child: DSTouchable(
                                    onPress: toSettlement,
                                    child: Container(
                                      height: 40,
                                      decoration: BoxDecoration(
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(20)),
                                          color: DSColors.white),
                                      child: Center(
                                        child: DSText(
                                          data: "收益提现",
                                          style: TextStyle(
                                              color: DSColors.primaryColor,
                                              fontSize: 14),
                                        ),
                                      ),
                                    ))),
                            Expanded(child: Container()),
                          ],
                        )
                      ],
                    ),
                  ))
                ],
              ),
            ),
          ),
          SizedBox(
            height: 100,
            child: Center(
              child: DSTagTheme(
                data: DSTagThemeData(
                    borderRadius: 5,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    color: DSColors.color_F8,
                    titleStyle: TextStyle(
                      color: DSColors.black3,
                      fontSize: 12,
                    )),
                child: Row(
                  children: titles.asMap().keys.map((index) {
                    return Expanded(
                        child: DSTouchable(
                      onPress: () {
                        headClick(index);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                            border: index != 2
                                ? Border(
                                    right: BorderSide(color: DSColors.color_E5))
                                : null),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            DSTag(
                              title: titles[index],
                              isFold: false,
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Obx(() {
                                  String text = "";
                                  if (index == 0) {
                                    text = Util.getPriceInFen2yuan(controller
                                        .settlementEntity.pending
                                        .toString());
                                  } else if (index == 1) {
                                    text = Util.getPriceInFen2yuan(controller
                                        .settlementEntity
                                        .outstandingOrdersIncome
                                        .toString());
                                  } else if (index == 2) {
                                    text = controller.settlementEntity.bankCards
                                        .toString();
                                  }
                                  return DSText(
                                    data: text,
                                    style: TextStyle(
                                      color: index == 0
                                          ? DSColors.primaryColor
                                          : DSColors.black3,
                                      fontSize: 18,
                                    ),
                                  );
                                })
                              ],
                            )
                          ],
                        ),
                      ),
                    ));
                  }).toList(),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  /// 操作
  Widget getAction() {
    final titles = ["收支记录", "提现记录", "身份认证", "支付设置"];
    final icons = [
      Icons.wallet_giftcard,
      Icons.wallet_giftcard,
      Icons.wallet_giftcard,
      Icons.wallet_giftcard
    ];
    return Container(
      color: DSColors.white,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Column(
        children: titles.asMap().keys.map((index) {
          return DSTouchable(
            onPress: () {
              actions(index);
            },
            child: Container(
              height: 45,
              decoration: BoxDecoration(
                border: index != titles.length - 1
                    ? Border(bottom: BorderSide(color: DSColors.color_EE))
                    : null,
              ),
              child: Row(
                children: [
                  Icon(
                    icons[index],
                    size: 20,
                    color: DSColors.black6,
                  ),
                  const SizedBox(
                    width: 8,
                  ),
                  Expanded(
                      child: DSText(
                    data: titles[index],
                    style: TextStyle(color: DSColors.black6, fontSize: 14),
                  )),
                  if (index == 2)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 4, vertical: 1),
                      decoration: BoxDecoration(
                        borderRadius:
                            const BorderRadius.all(Radius.circular(3)),
                        color: DSColors.color_F8,
                      ),
                      child: Obx(() {
                        return DSText(
                          data: controller.userIdState.value.status == null
                              ? ""
                              : controller.userIdState.value.status == 0
                                  ? "审核不通过"
                                  : controller.userIdState.value.status == 1
                                      ? "审核中"
                                      : controller.userIdState.value.status == 2
                                          ? "已认证"
                                          : "未认证",
                          style:
                              TextStyle(color: DSColors.black9, fontSize: 10),
                        );
                      }),
                    ),
                  if (index == 2) const SizedBox(width: 8),
                  Icon(
                    Icons.keyboard_arrow_right,
                    size: 20,
                    color: DSColors.black9,
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  ///
  void headClick(int index) {
    if (index == 0) {
      /// 跳转未审核
      Get.toNamed<dynamic>(UserPageKeys.unExamineUnArrival, arguments: 0);
    } else if (index == 1) {
      /// 跳转未到账
      Get.toNamed<dynamic>(UserPageKeys.unExamineUnArrival, arguments: 1);
    } else if (index == 2) {
      Get.toNamed<dynamic>(UserPageKeys.bankCardList);
    }
  }

  /// 金额问题
  void toMoneyHelp() {
    Get.toNamed<dynamic>(UserPageKeys.amountProblem);
  }

  Future<bool> checkPermission() async {
    final Map<Permission, PermissionStatus> statuses = await [
      Permission.storage,
    ].request();

    if (statuses[Permission.storage]!.isGranted) {
      return true;
    } else {
      DSToast.show(text: "定位失败，尚未允许使用定位权限，请设置");
      return false;
    }
  }

  /// 提现
  Future<void> toSettlement() async {
    final dynamic result =
        await Get.toNamed<dynamic>(UserPageKeys.settlement, arguments: "user");
    if (result == "refresh") {
      refresh();
    }
  }

  /// 操作
  void actions(int index) {
    if (index == 0) {
      Get.toNamed<dynamic>(UserPageKeys.incomeExpensesRecords);
    } else if (index == 1) {
      Get.toNamed<dynamic>(UserPageKeys.withdrawalRecords);
    } else if (index == 2) {
      Get.toNamed<dynamic>(UserPageKeys.identityAuthentication);
    }
  }
}
