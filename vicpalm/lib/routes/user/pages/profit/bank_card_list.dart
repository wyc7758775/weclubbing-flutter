import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/bank_card_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/bank_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/bankcard_entity.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/bank_card_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

/// 银行卡列表
@GetXRouteGetPage(name: UserPageKeys.bankCardList, binding: BankCardBinding)
class BankCardList extends StatefulWidget {
  ///
  const BankCardList({Key? key}) : super(key: key);

  @override
  _BankCardListState createState() => _BankCardListState();
}

class _BankCardListState extends State<BankCardList> {
  ///
  final controller = Get.find<BankCardController>();

  @override
  void initState() {
    super.initState();
    // Future.delayed(Duration.zero, () {
    //   controller.getBankCard();
    // });
  }

  /*
  /// 刷新
  Future<bool> refresh() async {
    await controller.getBankCard();
    return true;
  }

   */

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: "我的银行卡",
        body: SafeArea(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
            child: getBankCardList(),
          ),
        ));
  }

  Widget getBankCardList() {
    return DSList<BankcardEntity>.list(
      footer: getAction(),
      listController: controller.listController,
      requestNetworkData: controller.getBankCardData,
      itemBuilder: (BankcardEntity item, int index) {
        return Column(
          children: [
            DSTouchable(
              onPress: () {
                toCardDetails(index);
              },
              child: BankCardItem(
                item: controller.dataList[index],
              ),
            ),
          ],
        );
      },
    );
  }

  /// 添加银行卡
  Widget getAction() {
    return DSTouchable(
      onPress: toAddBankCard,
      child: Container(
        height: 64,
        margin: const EdgeInsets.only(top: 6),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(12)),
            color: DSColors.white),
        child: Row(
          children: [
            SizedBox(
              width: 40,
              height: 40,
              // decoration: BoxDecoration(
              //   color: DSColors.white,
              //   borderRadius: const BorderRadius.all(Radius.circular(10)),
              //   border: Border.all(color: DSColors.color_EE),
              // ),
              child: Center(
                child: Icon(
                  Icons.add,
                  size: 25,
                  color: DSColors.black3,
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
                  style: TextStyle(color: DSColors.black3, fontSize: 14),
                ),
                Container(
                  width: 1,
                  height: 16,
                  color: DSColors.color_EE,
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                ),
                DSText(
                  data: "个人储蓄",
                  style: TextStyle(fontSize: 12, color: DSColors.black6),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  /*
  Widget getBankCardList(){
    return Obx(() {
      return EasyRefresh(
        onRefresh: refresh,
        child: ListView.builder(
          itemCount: controller.dataList.length + 1,
          itemBuilder: (BuildContext context, int index) {
            if (index != controller.dataList.length) {
              return DSTouchable(
                onPress: () {
                  toCardDetails(index);
                },
                child: BankCardItem(
                  item: controller.dataList[index],
                ),
              );
            } else {
              return DSTouchable(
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
                          border: Border.all(color: DSColors.color_EE),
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
                                color: DSColors.black3, fontSize: 14),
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
              );
            }
          },
        ),
      );
    });
  }

   */

  /// 跳转详情
  void toCardDetails(int index) {
    controller.bankCard = controller.dataList[index];
    Get.toNamed<dynamic>(UserPageKeys.bankCardDetails)!.then((dynamic value) {
      // if (value != null) {
      controller.listController.callRefresh();
      // }
    });
  }

  /// 跳转新增卡
  void toAddBankCard() {
    Get.toNamed<dynamic>(UserPageKeys.editBankCard)!.then((dynamic value) {
      controller.listController.callRefresh();
    });
  }
}

/// 银行卡项
class BankCardItem extends StatelessWidget {
  ///
  BankCardItem({Key? key, required this.item}) : super(key: key);

  /// 银行卡数据
  final BankcardEntity item;

  /// 银行卡图片
  final bankCardImage = <String, List<String>>{
    "default": [
      "assets/images/wallet/bankCard/defaults.png",
      "assets/images/wallet/bankCard/icon/default.png"
    ],
    '华夏银行': [
      "assets/images/wallet/bankCard/HXYHs.png",
      "assets/images/wallet/bankCard/icon/HXYH.png"
    ],
    '交通银行': [
      "assets/images/wallet/bankCard/JTYHs.png",
      "assets/images/wallet/bankCard/icon/JTYH.png"
    ],
    '上海浦东发展银行': [
      "assets/images/wallet/bankCard/SHPDFZYHs.png",
      "assets/images/wallet/bankCard/icon/SHPDFZYH.png"
    ],
    '兴业银行': [
      "assets/images/wallet/bankCard/XYYHs.png",
      "assets/images/wallet/bankCard/icon/XYYH.png"
    ],
    '中国工商银行': [
      "assets/images/wallet/bankCard/ZGGSYHs.png",
      "assets/images/wallet/bankCard/icon/ZGGSYH.png"
    ],
    '中国建设银行': [
      "assets/images/wallet/bankCard/ZGJSYHs.png",
      "assets/images/wallet/bankCard/icon/ZGJSYH.png"
    ],
    '中国民生银行': [
      "assets/images/wallet/bankCard/ZGMSYHs.png",
      "assets/images/wallet/bankCard/icon/ZGMSYH.png"
    ],
    '中国农业银行': [
      "assets/images/wallet/bankCard/ZGNYYHs.png",
      "assets/images/wallet/bankCard/icon/ZGNYYH.png"
    ],
    '中国银行': [
      "assets/images/wallet/bankCard/ZGYHs.png",
      "assets/images/wallet/bankCard/icon/ZGYH.png"
    ],
    '招商银行': [
      "assets/images/wallet/bankCard/ZSYHs.png",
      "assets/images/wallet/bankCard/icon/ZSYH.png"
    ],
    '中信银行': [
      "assets/images/wallet/bankCard/ZXYHs.png",
      "assets/images/wallet/bankCard/icon/ZXYH.png"
    ],
  };

  @override
  Widget build(BuildContext context) {
    final String cardNo = item.bankCard ?? "";
    final int count = cardNo.length ~/ 4;
    final String last =
        cardNo.substring(cardNo.length - cardNo.length % 4, cardNo.length);

    final Widget dian = Wrap(
      children: List.filled(count, 1).map((e) {
        return Container(
          margin: const EdgeInsets.only(right: 15),
          child: Wrap(
            spacing: 3,
            children: List.filled(4, 1)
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
      }).toList(),
    );

    final String bg =
        bankCardImage[item.bank]?[0] ?? bankCardImage["default"]![0];
    final String icon =
        bankCardImage[item.bank]?[1] ?? bankCardImage["default"]![1];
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
                    child: Image.asset(bg, fit: BoxFit.cover),
                  )
                ],
              ),
              Column(
                children: [
                  Container(
                    padding:
                        const EdgeInsets.only(left: 20, right: 15, top: 15),
                    child: IntrinsicHeight(
                      child: Row(
                        children: [
                          Container(
                            width: 35,
                            height: 35,
                            decoration: BoxDecoration(
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(20)),
                              color: DSColors.white.withOpacity(0.8),
                            ),
                            child: Center(
                              child: ClipRRect(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(12)),
                                  child:
                                      Image.asset(icon, width: 24, height: 24)),
                            ),
                          ),
                          const SizedBox(
                            width: 6,
                          ),
                          Expanded(
                            child: SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        item.bank ?? "",
                                        style: TextStyle(
                                            color: DSColors.white,
                                            fontSize: 14),
                                      ),
                                      DSText(
                                        data: item.isDefault == 1
                                            ? "默认银行卡"
                                            : item.isCompanyAccount == 1
                                                ? "对公账户"
                                                : "",
                                        style: TextStyle(
                                            fontSize: 11,
                                            color: DSColors.white),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      DSText(
                                        data: "储蓄卡",
                                        style: TextStyle(
                                            color: DSColors.white,
                                            fontSize: 11),
                                      )
                                    ],
                                  ),
                                ],
                              ),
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
                        DSText(
                          data: last,
                          style: TextStyle(color: DSColors.white, fontSize: 20),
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
