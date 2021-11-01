import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 购物环境个人中心
class UserShoppingTabPage extends StatefulWidget {
  ///
  const UserShoppingTabPage({Key? key}) : super(key: key);

  @override
  _UserShoppingTabPageState createState() => _UserShoppingTabPageState();
}

class _UserShoppingTabPageState extends State<UserShoppingTabPage> {
  @override
  Widget build(BuildContext context) {
    return PageWidget(
        showAppBar: false,
        body: SingleChildScrollView(
          child: Stack(
            children: [
              getHeadBg(),
              Column(
                children: [
                  getHeader(),
                  getOrder(),
                  getProfit(),
                  toBePromoter(),
                  getAction(),
                  getJoinUs(),
                ],
              )
            ],
          ),
        ));
  }

  Widget getHeadBg() {
    return Row(
      children: [
        Expanded(
          child: Image.network(
            "https://img0.baidu.com/it/u=2986114791,2667770254&fm=26&fmt=auto&gp=0.jpg",
            height: 245,
            fit: BoxFit.cover,
          ),
        )
      ],
    );
  }

  Widget getHeader() {
    final titles = ["我的收藏", "浏览记录", "购物车", "会员卡"];
    final count = [7, 65, 29, 7];
    return SizedBox(
      height: 210,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 55,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.circular(10)),
                  child: Image.network(
                    CardCommon.squareImage,
                    width: 55,
                    height: 55,
                    fit: BoxFit.fill,
                  ),
                ),
                const SizedBox(
                  width: 8,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DSText(
                        data: "wx冥王",
                        style: TextStyle(color: DSColors.white, fontSize: 14),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      DSText(
                        data: "Tel:13333333333",
                        style: TextStyle(color: DSColors.white, fontSize: 10),
                      ),
                    ],
                  ),
                ),
                DSTouchable(
                  onPress: toCustomerService,
                  child: Icon(
                    Icons.headset_mic,
                    color: DSColors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(
                  width: 8,
                ),
                DSTouchable(
                  onPress: toSetting,
                  child: Icon(
                    DSIcons.setting,
                    color: DSColors.white,
                    size: 20,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 24,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: titles.asMap().keys.map((index) {
              return DSTouchable(
                onPress: () {
                  toMainAction(index: index);
                },
                child: Column(
                  children: [
                    DSText(
                      data: count[index].toString(),
                      style: TextStyle(fontSize: 16, color: DSColors.white),
                    ),
                    const SizedBox(height: 8),
                    DSText(
                      data: titles[index],
                      style: TextStyle(fontSize: 10, color: DSColors.white),
                    )
                  ],
                ),
              );
            }).toList(),
          )
        ],
      ),
    );
  }

  Widget getOrder() {
    final titles = ["待支付", "待核销", "待发货", "待收货", "售后"];
    final icons = [
      Icons.file_copy_sharp,
      Icons.file_copy_sharp,
      Icons.file_copy_sharp,
      Icons.file_copy_sharp,
      Icons.file_copy_sharp
    ];
    return Container(
      padding: const EdgeInsets.all(15),
      margin: const EdgeInsets.only(left: 15, right: 15, bottom: 10),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        color: DSColors.white,
      ),
      child: Column(
        children: [
          DSTouchable(
            onPress: toOrder,
            child: Row(
              children: [
                Expanded(
                    child: DSText(
                  data: "我的订单",
                  style: TextStyle(color: DSColors.black, fontSize: 14),
                )),
                DSText(
                  data: "全部订单",
                  style: TextStyle(color: DSColors.black9, fontSize: 12),
                ),
                Icon(
                  Icons.keyboard_arrow_right,
                  size: 15,
                  color: DSColors.color_E5,
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: titles.asMap().keys.map((index) {
              return DSTouchable(
                onPress: () {
                  toOrder(index: index);
                },
                child: Column(
                  children: [
                    Icon(
                      icons[index],
                      size: 25,
                      color: DSColors.black,
                    ),
                    const SizedBox(height: 10),
                    DSText(
                      data: titles[index],
                      style: TextStyle(color: DSColors.black3, fontSize: 10),
                    ),
                  ],
                ),
              );
            }).toList(),
          )
        ],
      ),
    );
  }

  Widget getProfit() {
    final titles = ["可提现金额", "未审核/未到账", "银行卡"];
    return Container(
      margin: const EdgeInsets.only(left: 15, right: 15, bottom: 10),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        color: DSColors.white,
      ),
      child: Column(
        children: [
          DSTouchable(
            onPress: toProfit,
            child: Container(
              padding: const EdgeInsets.all(15),
              child: Row(
                children: [
                  Expanded(
                      child: DSText(
                    data: "我的收益",
                    style: TextStyle(color: DSColors.black, fontSize: 14),
                  )),
                  DSText(
                    data: "进入收益",
                    style: TextStyle(color: DSColors.black9, fontSize: 12),
                  ),
                  Icon(
                    Icons.keyboard_arrow_right,
                    size: 15,
                    color: DSColors.color_E5,
                  ),
                ],
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: titles.asMap().keys.map((index) {
              double value = 0;
              Widget temp = Row(
                children: [
                  DSText(
                    data: value.toDouble().toInt().toString(),
                    style: TextStyle(color: DSColors.black, fontSize: 14),
                  ),
                  if (index != 3)
                    const SizedBox(
                      width: 3,
                    ),
                  if (index != 3)
                    DSText(
                      data: "元",
                      style: TextStyle(fontSize: 9, color: DSColors.black6),
                    ),
                ],
              );
              return DSTouchable(
                onPress: () {
                  toProfit(index: index);
                },
                child: Column(
                  children: [
                    temp,
                    const SizedBox(height: 10),
                    DSText(
                      data: titles[index],
                      style: TextStyle(color: DSColors.black3, fontSize: 10),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
          const SizedBox(
            height: 15,
          ),
        ],
      ),
    );
  }

  Widget toBePromoter() {
    return DSTouchable(
      onPress: toPromoter,
      child: Container(
        height: 90,
        margin: const EdgeInsets.only(left: 12, right: 12, bottom: 10),
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(12)),
              child: Row(
                children: [
                  Expanded(
                    child: Image.network(
                      CardCommon.longImage,
                      height: 90,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
                left: 15,
                bottom: 10,
                child: Container(
                  width: 85,
                  height: 25,
                  padding: const EdgeInsets.only(left: 12.5),
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(12.5)),
                    color: DSColors.black.withOpacity(0.5),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      DSText(
                        data: "立即申请",
                        style: TextStyle(fontSize: 10, color: DSColors.white),
                      ),
                      Container(
                        width: 25,
                        height: 25,
                        decoration: BoxDecoration(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(12.5)),
                          color: DSColors.white,
                          border: Border.all(
                              color: DSColors.black.withOpacity(0.5)),
                        ),
                        child: Center(
                          child: Icon(
                            Icons.keyboard_arrow_right,
                            size: 20,
                            color: DSColors.primaryColor,
                          ),
                        ),
                      )
                    ],
                  ),
                ))
          ],
        ),
      ),
    );
  }

  Widget getAction() {
    final cellWidth = (MediaQuery.of(context).size.width - 30) / 4;
    final titles = ["收货地址", "版本更新", "分享APP", "学习园地", "协议管理", "优惠券"];
    final icons = [
      Icons.airplanemode_active_outlined,
      Icons.airplanemode_active_outlined,
      Icons.airplanemode_active_outlined,
      Icons.airplanemode_active_outlined,
      Icons.airplanemode_active_outlined,
      Icons.airplanemode_active_outlined,
    ];
    final int count = titles.length ~/ 4;
    final Widget grid = GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        childAspectRatio: (cellWidth / 70).toDouble(),
      ),
      itemBuilder: (BuildContext context, int index) {
        return DSTouchable(
          onPress: () {
            toOtherAction(index: index);
          },
          child: Container(
            decoration: index < count * 4
                ? BoxDecoration(
                    border:
                        Border(bottom: BorderSide(color: DSColors.color_F8)),
                  )
                : null,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icons[index],
                  size: 25,
                  color: DSColors.black,
                ),
                const SizedBox(
                  height: 8,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    DSText(
                      data: titles[index],
                      style: TextStyle(color: DSColors.black3, fontSize: 10),
                    )
                  ],
                ),
              ],
            ),
          ),
        );
      },
      itemCount: titles.length,
    );
    return Container(
      margin: const EdgeInsets.only(left: 15, right: 15, bottom: 10),
      decoration: BoxDecoration(
          color: DSColors.white,
          borderRadius: const BorderRadius.all(Radius.circular(12))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 15, top: 15),
            child: DSText(
              data: "辅助功能",
              style: TextStyle(fontSize: 14, color: DSColors.black),
            ),
          ),
          const SizedBox(
            height: 8,
          ),
          MediaQuery.removePadding(
            context: context,
            removeTop: true,
            removeBottom: true,
            child: grid,
          )
        ],
      ),
    );
  }

  Widget getJoinUs() {
    return DSTouchable(
      onPress: toJoinUs,
      child: Container(
        height: 55,
        margin: const EdgeInsets.only(left: 15, right: 15, bottom: 90),
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(12)),
              child: Row(
                children: [
                  Expanded(
                      child: Image.network(
                    CardCommon.longImage,
                    height: 55,
                    fit: BoxFit.cover,
                  ))
                ],
              ),
            ),
            Positioned(
                right: 16,
                top: 13,
                child: Container(
                  width: 70,
                  height: 27,
                  decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(15)),
                      color: DSColors.white),
                  child: Center(
                    child: DSText(
                      data: "立即入住",
                      style:
                          TextStyle(color: DSColors.primaryColor, fontSize: 10),
                    ),
                  ),
                ))
          ],
        ),
      ),
    );
  }

  /// 加入我们
  void toJoinUs() {}

  /// 辅助功能
  void toOtherAction({required int index}) {
    if (index == 0) {
      Get.toNamed<dynamic>(AddressPageKeys.addAddressPage);
    }
  }

  /// 点击推广人
  void toPromoter() {}

  /// 点击收益(进入收益为空，可提现0，未审核1，银行卡2)
  void toProfit({int? index}) {
    Get.toNamed<dynamic>(UserPageKeys.myProfit);
  }

  /// 点击订单
  void toOrder({int? index}) {
    if (index == 4) {
    } else {
      Get.toNamed<dynamic>(OrderPageKeys.orderList,
          arguments: index == null ? 0 : index + 1);
    }
  }

  /// 点击主要功能(收藏，浏览，购物车，会员卡)
  void toMainAction({required int index}) {
    if (index == 0) {
      /// 我的收藏
      Get.toNamed<dynamic>(UserPageKeys.collectionPage);
    } else if (index == 1) {
      Get.toNamed<dynamic>(UserPageKeys.browseRecordsPage);
    } else if (index == 2) {
      Get.toNamed<dynamic>(GoodsPageKeys.shoppingCartPage);
    } else if (index == 3) {}
  }

  /// 客服
  void toCustomerService() {}

  /// 设置
  void toSetting() {}
}
