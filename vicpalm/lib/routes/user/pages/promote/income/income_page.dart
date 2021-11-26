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
                  color: DSColors.color_F8,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Text(
                  hint ?? "",
                  style: TextStyle(
                    fontSize: 12,
                    color: DSColors.color_494949,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                  top: DSCommonStyles.spacingMd,
                  // left: 10,
                  // right: 10,
                ),
                child: Text(
                  text ?? "0",
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: color ?? DSColors.primaryColor,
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
      color: Colors.white,
      padding: EdgeInsets.only(
        left: DSCommonStyles.spacingSm,
        top: DSCommonStyles.spacingMd,
        right: DSCommonStyles.spacingSm,
      ),
      child: Column(
        children: [
          Container(
            height: 155,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  DSColors.color_5ABDFF,
                  DSColors.main_color_blue,
                ],
              ),
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "可提现推广收益(元)",
                        style: TextStyle(
                          color: DSColors.white,
                          fontSize: 12,
                        ),
                      ),
                      DSTouchable(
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
                          children: const [
                            Icon(
                              Icons.help_outline,
                              color: Colors.white,
                              size: 15,
                            ),
                            SizedBox(
                              width: 8,
                            ),
                            Text(
                              "金额问题",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                Container(
                  height: 0.5,
                  color: DSColors.white.withOpacity(0.1),
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: Obx(() {
                          return Text(
                            _promoteController.settlementSum.merchantWaiting !=
                                    null
                                ? Util.getPriceInFen2yuan(_promoteController
                                    .settlementSum.merchantWaiting!
                                    .toString())
                                : "0.0",
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 160 / 4,
                              color: Colors.white,
                            ),
                          );
                        }),
                      ),
                      DSButtonTheme(
                        data: const DSButtonThemeData(
                          buttonLargeSizeHeight: 32,
                          buttonPrimaryTypeBackgroundColor: Colors.white,
                          buttonPrimaryTypeColor: Colors.blue,
                          buttonLargeSizePaddingHorizontal: 29,
                        ),
                        child: DSButton(
                          type: DSButtonType.primary,
                          size: DSButtonSize.large,
                          onPress: () async {
                            final dynamic result = await Get.toNamed<dynamic>(
                              UserPageKeys.settlement,
                              arguments: "merchant",
                            );
                            if (result == "refresh") {
                              _promoteController.incomeRequest();
                            }
                          },
                          text: "结算提现",
                        ),
                      ),
                    ],
                  ),
                )
              ],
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
                  color: DSColors.borderColor,
                ),
                Obx(() {
                  return unreviewedAndPendingIncomeItem(
                    hint: "待收入",
                    text: Util.getPriceInFen2yuan(
                        (_promoteController.settlementSum.incomeWait ?? 0)
                            .toString()),
                    color: Colors.black,
                    onPress: () {
                      Get.toNamed<dynamic>(UserPageKeys.bonusPage);
                    },
                  );
                }),
                Container(
                  width: 0.5,
                  height: 60,
                  color: DSColors.borderColor,
                ),
                Obx(() {
                  return unreviewedAndPendingIncomeItem(
                    hint: "企业银行卡",
                    text:
                        "${_promoteController.settlementSum.merchantBankCard ?? "0"}",
                    color: Colors.black,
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
    IconData? icon = Icons.help_outline,
    String? labelLeft = "标签",
    Widget? labelRight,
    bool isShowBorder = true,
    Function()? onPress,
  }) {
    return Container(
      color: DSColors.white,
      child: DSTouchable(
        onPress: onPress,
        child: Column(
          children: [
            Container(
              height: 48,
              margin: const EdgeInsets.symmetric(
                horizontal: 12,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Icon(
                          icon,
                          color: DSColors.primaryColor,
                          size: 20,
                        ),
                        const SizedBox(
                          width: 8,
                        ),
                        Flexible(
                          child: Text(
                            labelLeft ?? "",
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.normal,
                              color: DSColors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Flexible(
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5,
                            ),
                            // color: Colors.red,
                            alignment: Alignment.centerRight,
                            child: labelRight ?? Container(),
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_ios_outlined,
                          color: DSColors.black9,
                          size: 12,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            if (isShowBorder)
              Container(
                width: MediaQuery.of(context).size.width,
                margin: const EdgeInsets.only(left: 12),
                height: 0.5,
                color: DSColors.borderColor,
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
          onPress: () {
            Get.toNamed<dynamic>(UserPageKeys.withdrawalRecords);
          },
        ),
        itemView(
          labelLeft: "奖励金",
          onPress: () {
            Get.toNamed<dynamic>(UserPageKeys.bonusPage);
          },
        ),
        Obx(() {
          return itemView(
              labelLeft: "实名认证",
              labelRight: _promoteController
                          .certification.idCardCertification?.status !=
                      null
                  ? _promoteController.approvalStatusView(
                      status: _promoteController
                          .certification.idCardCertification!.status!,
                    )
                  : Container(),
              onPress: () {
                Get.toNamed<dynamic>(UserPageKeys.identityAuthentication);
              });
        }),
        Obx(() {
          return itemView(
            labelLeft: "资质认证",
            labelRight:
                _promoteController.certification.licenseCertification?.status !=
                        null
                    ? _promoteController.approvalStatusView(
                        status: _promoteController
                            .certification.licenseCertification!.status!,
                      )
                    : Container(),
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

  @override
  Widget build(BuildContext context) {
    // return Scaffold(
    //   backgroundColor: const Color(0xFFF8F8F8),
    //   appBar: AppBar(
    //     elevation: 0.0,
    //     backgroundColor: Colors.white,
    //     iconTheme: const IconThemeData(
    //       color: Colors.black, //修改颜色
    //     ),
    //     title: Text(
    //        "收益提现",
    //       style: TextStyle(
    //         color: DSColors.black,
    //         fontSize: 16,
    //         fontWeight: FontWeight.normal,
    //       ),
    //     ),
    //     centerTitle: true,
    //   ),
    //   body: SingleChildScrollView(
    //     child: Column(
    //       children: [
    //         amountDisplayAreaView(),
    //         const SizedBox(
    //           height: 12,
    //         ),
    //         itemDisplayAreaView(),
    //       ],
    //     ),
    //   ),
    // );

    // return PageWidget(
    //   titleLabel: "收益提现",
    //   body: EasyRefresh(
    //     onRefresh: () async {
    //       _promoteController.incomeRequest();
    //     },
    //     controller: _promoteController.incomeEasyRefresh,
    //     child: Column(
    //       children: [
    //         amountDisplayAreaView(),
    //         const SizedBox(
    //           height: 12,
    //         ),
    //         itemDisplayAreaView(),
    //       ],
    //     ),
    //   ),
    // );

    // return PageWidget(
    //   titleLabel: "收益提现",
    //   body: DSRefresher(
    //     onRefresh: () async {
    //       _promoteController.incomeRequest();
    //     },
    //     controller: _promoteController.incomeRefresher,
    //     child: Column(
    //       children: [
    //         amountDisplayAreaView(),
    //         const SizedBox(
    //           height: 12,
    //         ),
    //         itemDisplayAreaView(),
    //       ],
    //     ),
    //   ),
    // );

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
              const SizedBox(
                height: 12,
              ),
              itemDisplayAreaView(),
            ],
          );
        },
      ),
    );
  }
}
