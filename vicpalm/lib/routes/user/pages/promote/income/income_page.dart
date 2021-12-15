import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/industry_constant.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/promote_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/protocol/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// create by 韦斌 on 2021/8/16 16:42
/// 说明: 收益提现
class IncomePage extends StatefulWidget {
  /// 构造函数
  const IncomePage({Key? key}) : super(key: key);

  @override
  _IncomePageState createState() => _IncomePageState();
}

class _IncomePageState extends State<IncomePage>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
  }

  /// 控制器
  final _promoteController = Get.find<PromoteController>();

  /// 未审核和待收入模板
  Widget unreviewedAndPendingIncomeItem({
    Color? color,
    String? hint,
    String? text,
    Function()? onPress,
  }) {
    return Expanded(
      child: DSTouchable(
        onPress: onPress,
        child: SizedBox(
          // color: Colors.orange,
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: context.color_f8f8f8,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Text(
                  hint ?? "",
                  style: context.t12.copyWith(color: DSColors.color_494949),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                  top: context.wbSize.s12,
                  // left: 10,
                  // right: 10,
                ),
                child: Text(
                  text ?? "0",
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: color ?? context.color_primary,
                    fontSize: 18,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  /// 金额显示区
  Widget amountDisplayAreaView() {
    return Container(
      color: context.color_ffffff,
      padding: EdgeInsets.only(
        left: context.wbSize.s12,
        top: context.wbSize.s16,
        right: context.wbSize.s12,
      ),
      child: Column(
        children: [
          // Container(
          //   height: 155,
          //   decoration: BoxDecoration(
          //     borderRadius: BorderRadius.circular(context.wbSize.radius8),
          //     gradient: LinearGradient(
          //       begin: Alignment.topCenter,
          //       end: Alignment.bottomCenter,
          //       colors: [
          //         DSColors.color_5ABDFF,
          //         DSColors.main_color_blue,
          //       ],
          //     ),
          //   ),
          //   child: Column(
          //     children: [
          //       Padding(
          //         padding: EdgeInsets.symmetric(
          //           horizontal: context.wbSize.s12,
          //           vertical: context.wbSize.s12,
          //         ),
          //         child: Row(
          //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //           children: [
          //             Text(
          //               "可提现推广收益(元)",
          //               style: context.t12.color_ffffff(context),
          //             ),
          //             DSTouchable(
          //               onPress: () {
          //                 Get.toNamed<dynamic>(
          //                   ProtocolPageKeys.protocolPage,
          //                   arguments: {
          //                     "title": "金额问题", // 标题
          //                     "url":
          //                         IndustryConstant.promoter_wallet_money // url
          //                   },
          //                 );
          //               },
          //               child: Row(
          //                 children: [
          //                   Icon(
          //                     Icons.help_outline,
          //                     color: Colors.white,
          //                     size: context.wbSize.s14,
          //                   ),
          //                   SizedBox(
          //                     width: context.wbSize.s8,
          //                   ),
          //                   Text(
          //                     "金额问题",
          //                     style: context.t12.color_ffffff(context),
          //                   ),
          //                 ],
          //               ),
          //             )
          //           ],
          //         ),
          //       ),
          //       Container(
          //         height: 0.5,
          //         color: context.color_ffffff.withOpacity(0.1),
          //       ),
          //       Expanded(
          //         child: Column(
          //           mainAxisAlignment: MainAxisAlignment.spaceAround,
          //           children: [
          //             Padding(
          //               padding: EdgeInsets.symmetric(horizontal: 20),
          //               child: Obx(() {
          //                 return Text(
          //                   _promoteController.settlementSum.merchantWaiting !=
          //                           null
          //                       ? Util.getPriceInFen2yuan(_promoteController
          //                           .settlementSum.merchantWaiting!
          //                           .toString())
          //                       : "0.0",
          //                   overflow: TextOverflow.ellipsis,
          //                   style: const TextStyle(
          //                     fontSize: 160 / 4,
          //                     color: Colors.white,
          //                   ),
          //                 );
          //               }),
          //             ),
          //             DSButtonTheme(
          //               data: DSButtonThemeData(
          //                 buttonLargeSizeHeight: 32,
          //                 buttonPrimaryTypeBackgroundColor:
          //                     context.color_ffffff,
          //                 buttonPrimaryTypeColor: context.color_primary,
          //                 buttonLargeSizePaddingHorizontal: 29,
          //               ),
          //               child: DSButton(
          //                 type: DSButtonType.primary,
          //                 size: DSButtonSize.large,
          //                 onPress: () async {
          //                   final dynamic result = await Get.toNamed<dynamic>(
          //                     UserPageKeys.settlement,
          //                     arguments: "merchant",
          //                   );
          //                   if (result == "refresh") {
          //                     _promoteController.incomeRequest();
          //                   }
          //                 },
          //                 text: "结算提现",
          //               ),
          //             ),
          //           ],
          //         ),
          //       )
          //     ],
          //   ),
          // ),
          AspectRatio(
            aspectRatio: 315 / 155,
            child: Container(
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
                        onPress: () {
                          Get.toNamed<dynamic>(
                            ProtocolPageKeys.protocolPage,
                            arguments: {
                              "title": "金额问题", // 标题
                              "url":
                                  IndustryConstant.promoter_wallet_money // url
                            },
                          );
                        },
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                "可提现金额(元)",
                                style: TextStyle(
                                  color: DSColors.white,
                                  fontSize: 13,
                                ),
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
                                    fontSize: 12,
                                    color: DSColors.white,
                                  ),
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
                              _promoteController
                                          .settlementSum.merchantWaiting !=
                                      null
                                  ? Util.getPriceInFen2yuan(_promoteController
                                      .settlementSum.merchantWaiting!
                                      .toString())
                                  : "0.0",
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
                                onPress: () async {
                                  final dynamic result =
                                      await Get.toNamed<dynamic>(
                                    UserPageKeys.settlement,
                                    arguments: "merchant",
                                  );

                                  if (result == "refresh") {
                                    _promoteController.incomeRequest();
                                  }
                                },
                                child: Container(
                                  height: 32,
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 115,
                                  ),
                                  decoration: BoxDecoration(
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(20)),
                                      color: DSColors.white),
                                  child: Center(
                                    child: Text(
                                      "收益提现",
                                      style: context.t16.color_primary(context),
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
          Padding(
            padding: EdgeInsets.only(
              top: 30,
              bottom: DSCommonStyles.spacingMd,
            ),
            child: Row(
              children: [
                Obx(() {
                  return unreviewedAndPendingIncomeItem(
                    hint: "未审核金额",
                    text: Util.getPriceInFen2yuan(
                        (_promoteController.settlementSum.merchantPending ?? 0)
                            .toString()),
                    onPress: () {
                      Get.toNamed<dynamic>(
                        UserPageKeys.unExamineUnArrival,
                        arguments: 2,
                      );
                    },
                  );
                }),
                Container(
                  width: 0.5,
                  height: 60,
                  color: context.color_f1f2f5,
                ),
                Obx(() {
                  return unreviewedAndPendingIncomeItem(
                    hint: "待收入",
                    text: Util.getPriceInFen2yuan(
                        (_promoteController.settlementSum.incomeWait ?? 0)
                            .toString()),
                    color: context.color_000000,
                    onPress: () {
                      Get.toNamed<dynamic>(UserPageKeys.bonusPage);
                    },
                  );
                }),
                Container(
                  width: 0.5,
                  height: 60,
                  color: context.color_f1f2f5,
                ),
                Obx(() {
                  return unreviewedAndPendingIncomeItem(
                    hint: "企业银行卡",
                    text:
                        "${_promoteController.settlementSum.merchantBankCard ?? "0"}",
                    color: context.color_000000,
                    onPress: () {
                      Get.toNamed<dynamic>(UserPageKeys.corporateBankCardPage);
                    },
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 条目-item
  Widget itemView({
    String url = 'assets/images/user/promote/icon_profit_take_notes.png',
    String? labelLeft = "标签",
    Widget? labelRight,
    bool isShowBorder = true,
    Function()? onPress,
  }) {
    return Container(
      color: context.color_ffffff,
      child: DSTouchable(
        onPress: onPress,
        child: Column(
          children: [
            Container(
              height: 48,
              margin: EdgeInsets.symmetric(
                horizontal: context.wbSize.s12,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  DSImage.asset(
                    url,
                    width: context.wbSize.s20,
                    height: context.wbSize.s20,
                  ),
                  SizedBox(
                    width: context.wbSize.s8,
                  ),
                  Expanded(
                    child: Text(
                      labelLeft ?? "",
                      overflow: TextOverflow.ellipsis,
                      style: context.t15.color_000000(context),
                    ),
                  ),
                  labelRight ?? Container(),
                  SizedBox(
                    width: context.wbSize.s8,
                  ),
                  Icon(
                    Icons.keyboard_arrow_right,
                    size: 20,
                    color: DSColors.black6,
                  ),
                ],
              ),
            ),
            if (isShowBorder)
              Container(
                width: MediaQuery.of(context).size.width,
                margin: EdgeInsets.only(left: context.wbSize.s12),
                height: 0.5,
                color: context.color_f1f2f5,
              ),
          ],
        ),
      ),
    );
  }

  /// 条目显示区
  Widget itemDisplayAreaView() {
    return Column(
      children: [
        itemView(
          labelLeft: "提现记录",
          url: "assets/images/user/promote/icon_profit_take_notes.png",
          onPress: () {
            Get.toNamed<dynamic>(UserPageKeys.withdrawalRecords);
          },
        ),
        itemView(
          labelLeft: "奖励金",
          url: "assets/images/user/promote/icon_profit_bonus.png",
          onPress: () {
            Get.toNamed<dynamic>(UserPageKeys.bonusPage);
          },
        ),
        Obx(() {
          return itemView(
              labelLeft: "实名认证",
              url: "assets/images/user/promote/icon_profit_certification_1.png",
              labelRight: approvalStatusView(
                status: _promoteController
                    .certification.idCardCertification?.status,
              ),
              onPress: () {
                Get.toNamed<dynamic>(UserPageKeys.identityAuthentication);
              });
        }),
        Obx(() {
          return itemView(
            labelLeft: "资质认证",
            url: "assets/images/user/promote/icon_profit_certification.png",
            labelRight: approvalStatusView(
              status:
                  _promoteController.certification.licenseCertification?.status,
            ),
            isShowBorder: false,
            onPress: () {
              Get.toNamed<dynamic>(
                UserPageKeys.certificationPage,
              );
            },
          );
        }),
      ],
    );
  }

  /// 审核状态
  Widget approvalStatusView({
    int? status,
  }) {
    var text = "未认证";
    var textColor = context.color_858c96;
    var bgColors = DSColors.white;

    if (status == 0) {
      text = '审核不通过';
      textColor = DSColors.color_FF3B30;
      bgColors = const Color(0x00e0efff);
    } else if (status == 1) {
      text = '审核中';
      textColor = DSColors.color_FF3B30;
      bgColors = DSColors.color_F8;
    } else if (status == 2) {
      text = "已认证";
      textColor = context.color_primary;
      bgColors = DSColors.color_F8;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 4,
        vertical: 1,
      ),
      decoration: BoxDecoration(
        color: bgColors,
        borderRadius: BorderRadius.circular(3),
      ),
      child: DSText(
        data: text,
        style: TextStyle(
          fontSize: 10,
          color: textColor,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "收益提现",
      body: DSLoader.withRefresher(
        request: () async {
          await _promoteController.incomeRequest();
          return const DSLoaderEvent.done();
        },
        onRefresh: () async {
          _promoteController.incomeRequest();
        },
        builder: (BuildContext context) {
          return Column(
            children: [
              amountDisplayAreaView(),
              SizedBox(
                height: context.wbSize.s12,
              ),
              itemDisplayAreaView(),
            ],
          );
        },
      ),
    );
  }
}
