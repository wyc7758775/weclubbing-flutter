import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_map.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/profit_controller.dart';
// import 'package:com_weclubbing_vicpalm/routes/user/widgets/map_data_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

@GetXRouteGetPage(
  name: UserPageKeys.myProfit,
  binding: ProfitBinding,
  middlewares: [
    MustSignIn,
  ],
)

/// 我的收益
class MyProfit extends StatefulWidget {
  ///
  const MyProfit({Key? key}) : super(key: key);

  @override
  _MyProfitState createState() => _MyProfitState();
}

class _MyProfitState extends State<MyProfit> {
  final controller = Get.find<ProfitController>();

  final temp = false.obs;
  final opacity = 1.0.obs;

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
  }

  Future<bool> preventExit() async {
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "我的收益",
      /*
      body: MerchantMap(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.width,
      ),

       */

      /*
      body: Column(
        children: [
          // MapWidget(),
          MerchantMap(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.width,
          ),
        ],
      ),

       */
      body: DSLoader.withRefresher(
        onRefresh: () async {
          await refresh();
        },
        request: () async {
          await refresh();
          return const DSLoaderEvent.done();
        },
        builder: (BuildContext context) {
          return SingleChildScrollView(
            child: Column(
              children: [
                // MapWidget(),
                getPanel(),
                getAction(),
              ],
            ),
          );
        },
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
            aspectRatio: 315 / 155,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(8)),
                gradient: const LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Color(0xff2E6DFF),
                    Color(0xff5ABDFF),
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
                  AspectRatio(
                    aspectRatio: 315 / 40,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        border: Border(
                            bottom: BorderSide(
                                color: DSColors.white.withOpacity(0.1))),
                      ),
                      child: DSTouchable(
                        onPress: toMoneyHelp,
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                "可提现金额(元)",
                                style: TextStyle(
                                    color: DSColors.white, fontSize: 13),
                              ),
                            ),
                            Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 1),
                                  child: Icon(
                                    Icons.help_outline,
                                    color: DSColors.white,
                                    size: 16,
                                  ),
                                ),
                                const SizedBox(
                                  width: 2,
                                ),
                                Text(
                                  "金额问题",
                                  style: TextStyle(
                                      fontSize: 12, color: DSColors.white),
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                      child: Container(
                    alignment: Alignment.center,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Obx(() => Text(
                              Util.getPriceInFen2yuan(controller
                                  .settlementEntity.orderWaiting
                                  .toString()),
                              style: TextStyle(
                                color: DSColors.white,
                                fontSize: 32,
                              ),
                            )),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: DSTouchable(
                                onPress: toSettlement,
                                child: Container(
                                  height: 32,
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 115),
                                  decoration: BoxDecoration(
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(20)),
                                      color: DSColors.white),
                                  child: Center(
                                    child: Text(
                                      "收益提现",
                                      style: TextStyle(
                                          color: DSColors.primaryColor,
                                          fontSize: 16),
                                    ),
                                  ),
                                ),
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  ))
                ],
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.only(top: 32, bottom: 16),
            child: Center(
              child: DSTagTheme(
                data: DSTagThemeData(
                    borderRadius: 10,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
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
                                    right: BorderSide(
                                        width: 0.5,
                                        color: DSColors.borderColor))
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
                                        .settlementEntity.orderPending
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
      "assets/images/my_profit/icon_revenue_records.png",
      "assets/images/my_profit/icon_withdrawal_records.png",
      "assets/images/my_profit/icon_identity _authentication.png",
      "assets/images/my_profit/icon_set _up.png",
    ];
    return Container(
      color: DSColors.white,
      padding: const EdgeInsets.only(left: 12),
      child: Column(
        children: titles.asMap().keys.map((index) {
          return DSTouchable(
            onPress: () {
              actions(index);
            },
            child: Container(
              padding: const EdgeInsets.only(right: 12),
              height: 48,
              decoration: BoxDecoration(
                border: index != titles.length - 1
                    ? Border(
                        bottom:
                            BorderSide(width: 0.5, color: DSColors.borderColor))
                    : null,
              ),
              child: Row(
                children: [
                  Image.asset(
                    icons[index],
                    width: 20,
                  ),
                  const SizedBox(
                    width: 8,
                  ),
                  Expanded(
                      child: Text(
                    titles[index],
                    style: TextStyle(color: DSColors.black, fontSize: 15),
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
                        return Text(
                          controller.userIdState.value.status == null
                              ? "未认证"
                              : controller.userIdState.value.status == 0
                                  ? "审核不通过"
                                  : controller.userIdState.value.status == 1
                                      ? "审核中"
                                      : controller.userIdState.value.status == 2
                                          ? "已认证"
                                          : "未认证",
                          style: TextStyle(
                              color: controller.userIdState.value.status == 0
                                  ? DSColors.color_FF6300
                                  : controller.userIdState.value.status == 1
                                      ? DSColors.color_FF6300
                                      : controller.userIdState.value.status == 2
                                          ? DSColors.primaryColor
                                          : DSColors.black6,
                              fontSize: 10),
                        );
                      }),
                    ),
                  if (index == 2) const SizedBox(width: 8),
                  Icon(
                    Icons.keyboard_arrow_right,
                    size: 20,
                    color: DSColors.black6,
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
      /// 银行卡列表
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
      // Share.show();
      Get.toNamed<dynamic>(UserPageKeys.withdrawalRecords);
    } else if (index == 2) {
      Get.toNamed<dynamic>(UserPageKeys.identityAuthentication);
    }
  }
}
