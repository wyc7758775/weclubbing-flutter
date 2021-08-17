import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/bank_card_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/bank_card_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 银行卡列表
@GetXRouteGetPage(name: UserPageKeys.bankCardList, binding: BankCardBinding)
class BankCardList extends GetView<BankCardController> {
  ///
  const BankCardList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    controller.onInit();
    return PageWidget(
        titleLabel: "银行卡",
        titleStyle: TextStyle(color: DSColors.black),
        leadingColor: DSColors.black,
        appBarColor: DSColors.white,
        body: SafeArea(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            child: EasyRefresh(
              onRefresh: refresh,
              child: ListView.builder(
                itemCount: 10,
                itemBuilder: (BuildContext context, int index) {
                  return Column(
                    children: [
                      DSTouchable(
                          onPress: toCardDetails, child: const BankCardItem()),
                      if (index == 10 - 1)
                        DSTouchable(
                          onPress: toAddBankCard,
                          child: Container(
                            height: 60,
                            margin: const EdgeInsets.only(top: 10),
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            decoration: BoxDecoration(
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(12)),
                                color: DSColors.white),
                            child: Row(
                              children: [
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: DSColors.white,
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(10)),
                                    border:
                                        Border.all(color: DSColors.color_EE),
                                  ),
                                  child: Center(
                                    child: Icon(
                                      Icons.add,
                                      size: 25,
                                      color: DSColors.primaryColor,
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  width: 12,
                                ),
                                Row(
                                  children: [
                                    DSText(
                                      data: "添加银行卡",
                                      style: TextStyle(
                                          color: DSColors.black3, fontSize: 12),
                                    ),
                                    const SizedBox(
                                      width: 12,
                                    ),
                                    DSText(
                                      data: "个人储蓄",
                                      style: TextStyle(
                                          fontSize: 12, color: DSColors.black9),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                        )
                    ],
                  );
                },
              ),
            ),
          ),
        ));
  }

  /// 跳转详情
  void toCardDetails() {
    Get.toNamed<dynamic>(UserPageKeys.bankCardDetails);
  }

  /// 刷新
  Future<bool> refresh() async {
    await Future<dynamic>.delayed(const Duration(seconds: 2));
    return true;
  }

  /// 跳转新增卡
  void toAddBankCard() {
    Get.toNamed<dynamic>(UserPageKeys.editBankCard);
  }
}

/// 银行卡项
class BankCardItem extends StatelessWidget {
  ///
  const BankCardItem({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Widget dian = Container(
      margin: const EdgeInsets.only(right: 15),
      child: Wrap(
        spacing: 3,
        children: <String>["", "", "", ""]
            .map((e) => Container(
                  width: 5,
                  height: 5,
                  decoration: BoxDecoration(
                      borderRadius:
                          const BorderRadius.all(Radius.circular(2.5)),
                      color: DSColors.white),
                ))
            .toList(),
      ),
    );

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: AspectRatio(
        aspectRatio: 290 / 115,
        child: ClipRRect(
          borderRadius: const BorderRadius.all(Radius.circular(12)),
          child: Stack(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Image.network(
                      CardCommon.longImage,
                      fit: BoxFit.cover,
                    ),
                  )
                ],
              ),
              Container(
                color: Colors.blue,
              ),
              Column(
                children: [
                  Container(
                    padding:
                        const EdgeInsets.only(left: 20, right: 15, top: 15),
                    child: IntrinsicHeight(
                      child: Row(
                        children: [
                          ClipRRect(
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(15)),
                              child: Image.network(
                                CardCommon.squareImage,
                                width: 30,
                                height: 30,
                              )),
                          const SizedBox(
                            width: 6,
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    DSText(
                                      data: "招商银行",
                                      style: TextStyle(
                                          color: DSColors.white, fontSize: 10),
                                    ),
                                    DSText(
                                      data: "默认银行卡",
                                      style: TextStyle(
                                          fontSize: 8, color: DSColors.white),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    DSText(
                                      data: "储蓄卡",
                                      style: TextStyle(
                                          color: DSColors.white, fontSize: 8),
                                    )
                                  ],
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                      child: Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        dian,
                        dian,
                        dian,
                        DSText(
                          data: "5828",
                          style: TextStyle(color: DSColors.white, fontSize: 16),
                        ),
                      ],
                    ),
                  ))
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
