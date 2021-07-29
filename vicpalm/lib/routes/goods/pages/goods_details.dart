import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/bindings/goods_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/goods_info_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/order_list.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/stepper/stepper.dart';
import 'package:weclubbing_design/widgets/stepper/stepper_theme.dart';
import 'package:weclubbing_design/widgets/swipe/swipe.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_container_styles.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_indicator_styles.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_styles.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';

/// 商品详情
@GetXRouteGetPage(name: GoodsPageKeys.goodsDetailsPage, binding: GoodsBinding)
class GoodsDetails extends StatefulWidget {
  ///
  const GoodsDetails({Key? key}) : super(key: key);

  @override
  _GoodsDetailsState createState() => _GoodsDetailsState();
}

class _GoodsDetailsState extends State<GoodsDetails> {
  final _goodsController = Get.find<GoodsInfoController>();

  /// 商品ID
  late String _goodsCode;

  @override
  void initState() {
    super.initState();

    /// 商品编号
    _goodsCode = Get.parameters["code"] == null ? "" : Get.parameters["code"]!;

    if (_goodsCode.isEmpty) {
      DSToast.show(text: "错误的ID");
    } else {
      Future.delayed(Duration.zero, () {
        _goodsController.getGoodsInfoFromRemote(_goodsCode);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: CustomScrollView(
              controller: _goodsController.scrollController,
              slivers: [
                SliverPersistentHeader(
                  pinned: true,
                  delegate: GoodsHeader(
                      minHeight: MediaQuery.of(context).padding.top + 50,
                      maxHeight: MediaQuery.of(context).size.width,
                      goodsCode: _goodsCode),
                ),
                SliverToBoxAdapter(
                  child: getGoodsMessage(),
                ),
                SliverToBoxAdapter(
                  child: Container(
                    key: _goodsController.key1,
                    color: DSColors.white,
                    child: Column(
                      children: [
                        getGoodsIntroduce(),
                        getGoodsImages(),
                      ],
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Container(
                    key: _goodsController.key2,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(
                            10,
                          ),
                          topRight: Radius.circular(10)),
                      color: DSColors.white,
                    ),
                    child: Column(
                      children: [
                        getGoodsAttr(),
                        getAddress(),
                        getRemark(),
                        getPay(),
                        getRecharge(),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
          getAction(),
        ],
      ),
    );
  }

  Widget getGoodsMessage() {
    return Obx(() {
      final _goods = _goodsController.goodsInfoMap[_goodsCode]?.goodsInfo;

      // /// 活动时间
      // final _endTime = _goods!.endTime;
      //
      // ///
      // final _price = _goods?.onshelf?.onshelfSkus?[0].priceYuan ?? "";
      //
      // final _jianyi = _goods?.

      final _title = _goods?.title;

      if (_goods == null) {
        return Container();
      }
      return Container(
        padding: const EdgeInsets.only(left: 12, right: 12, top: 12),
        decoration: BoxDecoration(
            border:
                Border(bottom: BorderSide(width: 12, color: DSColors.color_E5)),
            color: DSColors.white),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                DSText(
                  data: "￥",
                  style: TextStyle(color: DSColors.color_FF3B30, fontSize: 12),
                ),
                DSText(
                  data: "_goods.price",
                  style: TextStyle(color: DSColors.color_FF3B30, fontSize: 18),
                ),
                const SizedBox(
                  width: 8,
                ),
                DSText(
                  data: "￥300",
                  style: TextStyle(
                      color: DSColors.black9,
                      fontSize: 12,
                      decoration: TextDecoration.lineThrough),
                ),
                Expanded(child: Container()),
                DSText(
                  data: "长期有效",
                  style: TextStyle(fontSize: 12, color: DSColors.black9),
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.only(top: 20, bottom: 10),
              child: Row(
                children: [
                  Expanded(
                      child: DSText(
                    data: _title,
                    style: TextStyle(fontSize: 14, color: DSColors.black3),
                  ))
                ],
              ),
            ),
            Row(
              children: [
                Icon(
                  Icons.check_circle_outline,
                  size: 12,
                  color: DSColors.black9,
                ),
                const SizedBox(
                  width: 5,
                ),
                DSText(
                  data: "物流商品",
                  style: TextStyle(fontSize: 12, color: DSColors.black9),
                ),
                Expanded(child: Container()),
                Icon(
                  Icons.help_outline,
                  size: 12,
                  color: DSColors.black9,
                ),
                const SizedBox(
                  width: 5,
                ),
                DSText(
                  data: "玩法说明",
                  style: TextStyle(fontSize: 12, color: DSColors.black9),
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: DSColors.color_F2)),
              ),
              child: Row(
                children: [
                  DSTagTheme(
                    data: DSTagThemeData(
                      borderRadius: 4,
                      color: DSColors.color_F2,
                      titleStyle:
                          TextStyle(color: DSColors.black3, fontSize: 10),
                    ),
                    child: DSTag(
                      title: "支持退货",
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 44,
              child: Row(
                children: [
                  DSText(
                    data: "运费",
                    style: TextStyle(color: DSColors.black3, fontSize: 14),
                  ),
                  const SizedBox(
                    width: 9,
                  ),
                  DSText(
                    data: "天津发货",
                    style: TextStyle(color: DSColors.black9, fontSize: 12),
                  ),
                  const SizedBox(
                    width: 6,
                  ),
                  DSText(
                    data: "包邮",
                    style: TextStyle(color: DSColors.black9, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget getGoodsIntroduce() {
    return Container(
      padding: const EdgeInsets.only(top: 15, bottom: 8, left: 12, right: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DSText(
            data: "商品详情",
            style: TextStyle(
                fontSize: 15,
                color: DSColors.black3,
                fontWeight: FontWeight.bold),
          ),
          const SizedBox(
            height: 8,
          ),
          DSText(
            data: "高达50%纯正也椰奶，剩下50%这是木薯粉、糖、鸡蛋、盐和水果，干净健康的配料，小盆友也可以放心吃哦。",
            style: TextStyle(fontSize: 13, color: DSColors.black3),
          ),
        ],
      ),
    );
  }

  Widget getGoodsImages() {
    final List<String> images = [
      "http://n.sinaimg.cn/sinacn20190510s/87/w1080h607/20190510/0017-hwsffzc3790152.jpg",
      "http://img3.100bt.com/upload/ttq/20131130/1385814977414_middle.jpg",
      "http://n.sinaimg.cn/sinacn20190510s/87/w1080h607/20190510/0017-hwsffzc3790152.jpg",
      "http://img3.100bt.com/upload/ttq/20131130/1385814977414_middle.jpg",
      "http://n.sinaimg.cn/sinacn20190510s/87/w1080h607/20190510/0017-hwsffzc3790152.jpg",
      "http://img3.100bt.com/upload/ttq/20131130/1385814977414_middle.jpg",
      "http://n.sinaimg.cn/sinacn20190510s/87/w1080h607/20190510/0017-hwsffzc3790152.jpg",
      "http://img3.100bt.com/upload/ttq/20131130/1385814977414_middle.jpg",
    ];
    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(width: 12, color: DSColors.color_E5)),
      ),
      child: Column(
        children: images.asMap().keys.map((index) {
          return Image.network(
            images[index],
            width: MediaQuery.of(context).size.width,
          );
        }).toList(),
      ),
    );
  }

  Widget getAddress() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              DSText(
                data: "收货地址",
                style: TextStyle(
                  fontSize: 14,
                  color: DSColors.black3,
                ),
              ),
              DSTouchable(
                  onPress: () {},
                  child: Row(
                    children: [
                      DSText(
                        data: "地址管理",
                        style: TextStyle(fontSize: 14, color: DSColors.black3),
                      ),
                      Icon(
                        Icons.keyboard_arrow_right,
                        color: DSColors.black6,
                        size: 18,
                      )
                    ],
                  ))
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Column(
              children: [
                Row(
                  children: [
                    DSText(
                      data: "收货人",
                      style: TextStyle(
                          color: DSColors.black,
                          fontSize: 14,
                          fontWeight: FontWeight.bold),
                    ),
                    DSText(
                      data: "13333333333",
                      style: TextStyle(
                          color: DSColors.black,
                          fontSize: 14,
                          fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: DSText(
                        data:
                            "我是很长很长很长很长很长很长很长很长很长很长很长很长很长很长很长很长很长很长很长很长很长很长很长很长很长很长很长很长很长很长的收货地址",
                        style: TextStyle(
                          color: DSColors.black6,
                          fontSize: 12,
                        ),
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
          Row(
            children: [
              DSText(
                data: "支持退货退款",
                style: TextStyle(fontSize: 14, color: DSColors.black3),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget getGoodsAttr() {
    final List<String> tagList = ["银框白水银", "古铜黄水银", "古铜框茶片", "玫瑰金芭比粉"];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 50,
            child: Row(
              children: [
                DSText(
                  data: "商品详情",
                  style: TextStyle(
                      fontSize: 15,
                      color: DSColors.black3,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 100,
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.circular(5)),
                  child: Image.network(
                    "http://n.sinaimg.cn/sinacn20190510s/87/w1080h607/20190510/0017-hwsffzc3790152.jpg",
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(
                  width: 12,
                ),
                Expanded(
                    child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        DSText(
                          data: "￥" + "350",
                          style: TextStyle(
                              color: DSColors.color_FF3B30, fontSize: 14),
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        DSText(
                          data: "库存 " + "50",
                          style: TextStyle(color: DSColors.black9, fontSize: 8),
                        ),
                      ],
                    ),
                    Obx(() {
                      return DSTagTheme(
                        data: DSTagThemeData(
                          color: DSColors.color_F2,
                          borderRadius: 3,
                          titleStyle:
                              TextStyle(color: DSColors.black3, fontSize: 10),
                        ),
                        child: DSTag(
                          title: tagList[_goodsController.attrIndex],
                        ),
                      );
                    }),
                  ],
                ))
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.only(top: 12, bottom: 12),
            child: Obx(() {
              return Row(children: [
                SizedBox(
                  width: 40,
                  child: DSText(
                    data: "颜色",
                    style: TextStyle(fontSize: 14, color: DSColors.black3),
                  ),
                ),
                Expanded(
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 10,
                    children: tagList.asMap().keys.map((index) {
                      return DSTagTheme(
                        data: DSTagThemeData(
                          titleStyle: TextStyle(
                              color: index == _goodsController.attrIndex
                                  ? DSColors.primaryColor
                                  : DSColors.black3,
                              fontSize: 10),
                          color: index == _goodsController.attrIndex
                              ? DSColors.primaryColor.withOpacity(0.1)
                              : DSColors.color_F2,
                        ),
                        child: DSTag(
                          title: tagList[index],
                          click: () {
                            _goodsController.attrIndex = index;
                          },
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ]);
            }),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              DSText(
                data: "购买数量",
                style: TextStyle(fontSize: 14, color: DSColors.black3),
              ),
              Container(
                decoration:
                    BoxDecoration(border: Border.all(color: DSColors.color_E5)),
                child: DSStepperTheme(
                  data: DSStepperThemeData(
                      labelColor: DSColors.black3,
                      contentWidth: 40,
                      buttonWidth: 30,
                      contentHeight: 30,
                      buttonHeight: 30),
                  child: DSStepper(
                    min: 0,
                    // change: (value) {},
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget getRemark() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          DSText(
            data: "备注",
            style: TextStyle(color: DSColors.black3, fontSize: 14),
          ),
          const SizedBox(
            width: 12,
          ),
          Expanded(
            child: TextField(
              controller: _goodsController.editingController,
              textAlign: TextAlign.end,
              style: TextStyle(color: DSColors.black3, fontSize: 12),
              decoration: InputDecoration(
                  isDense: true,
                  border: InputBorder.none,
                  hintText: "可填写你对商品的要求(选填)",
                  hintStyle: TextStyle(color: DSColors.color_CC, fontSize: 14),
                  contentPadding: EdgeInsets.zero),
            ),
          )
        ],
      ),
    );
  }

  Widget getPay() {
    return Container(
      padding: const EdgeInsets.only(left: 12, right: 12),
      child: Column(
        children: [
          Container(
            height: 45,
            decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: DSColors.color_E5))),
            child: Row(
              children: [
                Expanded(
                    child: DSText(
                  data: "支付方式",
                  style: TextStyle(fontSize: 14, color: DSColors.black),
                )),
                DSIcon(
                  icon: DSIcons.wechat,
                  color: DSColors.green,
                  size: 20,
                ),
                const SizedBox(
                  width: 8,
                ),
                DSText(
                  data: "微信支付",
                  style: TextStyle(fontSize: 14, color: DSColors.black),
                ),
                Icon(
                  Icons.keyboard_arrow_right,
                  size: 20,
                  color: DSColors.black6,
                )
              ],
            ),
          ),
          getKeyValue(
              "核销截止时间", "2天内", DSColors.black3, DSColors.black9, 14, 14),
          getKeyValue(
              "商品总价", "￥950.00", DSColors.black3, DSColors.black9, 14, 14),
          getKeyValue(
              "物流计费", "￥0.00", DSColors.black3, DSColors.black9, 14, 14),
          Container(
            height: 45,
            decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: DSColors.color_E5))),
            child: Row(
              children: [
                Expanded(
                    child: DSText(
                  data: "使用券",
                  style: TextStyle(fontSize: 14, color: DSColors.black),
                )),
                const SizedBox(
                  width: 8,
                ),
                DSText(
                  data: "暂无符合条件的优惠券",
                  style: TextStyle(fontSize: 14, color: DSColors.red),
                ),
                Icon(
                  Icons.keyboard_arrow_right,
                  size: 18,
                  color: DSColors.black6,
                )
              ],
            ),
          ),
          getKeyValue("订单总价", "￥950.00", DSColors.black3, DSColors.red, 14, 14,
              isWeight: true),
        ],
      ),
    );
  }

  Widget getRecharge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border(
            top: BorderSide(color: DSColors.color_F8, width: 10),
            bottom: BorderSide(color: DSColors.color_F8, width: 10)),
      ),
      height: 76,
      child: Row(
        children: [
          Icon(
            Icons.check_circle,
            color: DSColors.primaryColor,
            size: 20,
          ),
          const SizedBox(
            width: 8,
          ),
          Expanded(
            child: DSText(
              data: "使用会员卡预充值抵扣",
              style: TextStyle(color: DSColors.black3, fontSize: 14),
            ),
          ),
          DSTouchable(
            child: Container(
              width: 56,
              height: 24,
              decoration: BoxDecoration(
                border: Border.all(
                  color: DSColors.primaryColor,
                ),
                borderRadius: const BorderRadius.all(Radius.circular(12)),
              ),
              child: Center(
                child: DSText(
                  data: "充值",
                  style: TextStyle(color: DSColors.primaryColor, fontSize: 14),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget getKeyValue(String title, String value, Color left, Color right,
      double leftSize, double rightSize,
      {bool isWeight = false}) {
    return SizedBox(
      height: 35,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          DSText(
            data: title,
            style: TextStyle(
                fontSize: leftSize,
                color: left,
                fontWeight: isWeight ? FontWeight.bold : FontWeight.normal),
          ),
          DSText(
            data: value,
            style: TextStyle(fontSize: rightSize, color: right),
          ),
        ],
      ),
    );
  }

  Widget getAction() {
    return Obx(() {
      if (_goodsController.isEnd) {
        return DSTouchable(
          child: Container(
            height: 40,
            decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(18)),
                color: DSColors.primaryColor),
            margin: EdgeInsets.only(
                left: 16,
                right: 16,
                bottom: MediaQuery.of(context).padding.bottom),
            child: Center(
              child: DSText(
                data: "立即支付",
                style: TextStyle(color: DSColors.white, fontSize: 16),
              ),
            ),
          ),
        );
      } else {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          margin:
              EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
          height: 48,
          child: Row(
            children: [
              Expanded(
                flex: 2,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DSTouchable(
                      onPress: () {
                        final String? code = _goodsController
                            .goodsInfoMap[_goodsCode]
                            ?.goodsInfo
                            ?.merchant
                            ?.code;
                        Get.toNamed<dynamic>(CompanyPageKeys.companyDetailsPage,
                            arguments: code);
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          DSIcon(
                            icon: Iconfont.iconCompany,
                            color: DSColors.color_9E,
                          ),
                          const SizedBox(
                            height: 2,
                          ),
                          DSText(
                            data: "企业",
                            style: TextStyle(
                                color: DSColors.color_9E, fontSize: 10),
                          )
                        ],
                      ),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        DSIcon(
                          icon: Iconfont.iconContact,
                          color: DSColors.color_9E,
                        ),
                        const SizedBox(
                          height: 2,
                        ),
                        DSText(
                          data: "联系",
                          style:
                              TextStyle(color: DSColors.color_9E, fontSize: 10),
                        )
                      ],
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        DSIcon(
                          icon: Iconfont.iconCollect,
                          color: DSColors.color_9E,
                        ),
                        const SizedBox(
                          height: 2,
                        ),
                        DSText(
                          data: "收藏",
                          style:
                              TextStyle(color: DSColors.color_9E, fontSize: 10),
                        )
                      ],
                    ),
                  ],
                ),
              ),
              // SizedBox(width: 37,),
              Expanded(child: Container()),
              Expanded(
                  flex: 3,
                  child: SizedBox(
                    height: 36,
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(18),
                                  bottomLeft: Radius.circular(18)),
                              color: DSColors.primaryColor.withOpacity(0.5),
                            ),
                            child: Center(
                              child: DSText(
                                data: "加入购物车",
                                style: TextStyle(
                                    color: DSColors.white, fontSize: 13),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: DSTouchable(
                            onPress: () {
                              Get.toNamed<dynamic>(OrderPageKeys.orderList);
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: const BorderRadius.only(
                                    topRight: Radius.circular(18),
                                    bottomRight: Radius.circular(18)),
                                color: DSColors.primaryColor,
                              ),
                              child: Center(
                                child: DSText(
                                  data: "立即购买",
                                  style: TextStyle(
                                      color: DSColors.white, fontSize: 13),
                                ),
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ))
            ],
          ),
        );
      }
    });
  }
}

///
class GoodsHeader extends SliverPersistentHeaderDelegate {
  /// 控制器
  final _goodsController = Get.find<GoodsInfoController>();

  /// 最小高度
  final double minHeight;

  /// 最大高度
  final double maxHeight;

  /// 商品编号
  final String goodsCode;

  ///
  GoodsHeader(
      {required this.minHeight,
      required this.maxHeight,
      required this.goodsCode});

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    final double opacity = shrinkOffset / (maxHeight - 50) >= 1
        ? 1
        : shrinkOffset / (maxHeight - 50);
    return Container(
      color: Colors.white,
      alignment: Alignment.center,
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (shrinkOffset <= maxHeight - 100) getSwiper(context, shrinkOffset),
          getNav(context, opacity),
          getTabBar(context, opacity),
        ],
      ),
    );
  } // 头部展示

  /// 商品轮播
  Widget getSwiper(BuildContext context, double shrinkOffset) {

    final String _imageKey = Get.parameters["image"] == null ? "" : Get.parameters["image"]!;

    return Obx(() {
      final _goods = _goodsController.goodsInfoMap[goodsCode]?.goodsInfo;

      if (_goods == null) {
        return Hero(
          tag: _imageKey,
          child: Image.network(
            _imageKey,
            height: MediaQuery.of(context).size.width,
            fit: BoxFit.cover,
          ),
        );
      }

      final Map _goodsImages = json.decode(
        _goods.fileJson.toString(),
      ) as Map;
      final List images = _goodsImages["illustration"] as List;

      return Opacity(
        opacity: 1 - shrinkOffset / maxHeight,
        child: Hero(
          tag: _imageKey,
          child: DSSwipe(
            styles: DSSwipeStyles(
              containerStyles: DSSwipeContainerStyles(
                height: 650,
              ),
              indicatorStyles: DSSwipeIndicatorStyles(
                width: 4,
                height: 4,
              ),
            ),
            children: images.asMap().keys.map((index) {
              final String url = images[index].toString();
              return Image.network(
                url,
                height: MediaQuery.of(context).size.width,
                fit: BoxFit.cover,
                scale: 1 - index / 10,
              );
            }).toList(),
          ),
        ),
      );
    });
  }

  /// 导航
  Widget getNav(BuildContext context, double opacity) {
    return Positioned(
      top: MediaQuery.of(context).padding.top,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            DSTouchable(
              onPress: () {
                Get.back<dynamic>();
              },
              child: Container(
                margin: const EdgeInsets.only(left: 12),
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(50)),
                    color: opacity == 1
                        ? DSColors.white
                        : DSColors.black.withOpacity(0.5)),
                child: Icon(
                  Icons.keyboard_arrow_left,
                  size: 30,
                  color: opacity == 1 ? DSColors.black : DSColors.white,
                ),
              ),
            ),
            Row(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(50)),
                      color: opacity == 1
                          ? DSColors.white
                          : DSColors.black.withOpacity(0.5)),
                  child: DSIcon(
                    icon: Iconfont.iconShoppingCart,
                    size: 20,
                    color: opacity == 1 ? DSColors.black : DSColors.white,
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 10, right: 12),
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(50)),
                      color: opacity == 1
                          ? DSColors.white
                          : DSColors.black.withOpacity(0.5)),
                  child: DSIcon(
                    icon: Iconfont.iconShareBack,
                    size: 20,
                    color: opacity == 1 ? DSColors.black : DSColors.white,
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  /// 标题栏tabBar
  Widget getTabBar(BuildContext context, double opacity) {
    return Obx(() {
      final List<String> titles = ["商品", "详情", "购买"];

      final List<Widget> list = [];

      for (int i = 0; i < titles.length; i++) {
        list.add(DSTouchable(
          onPress: () {
            _goodsController.currentIndex = i;
          },
          child: Column(
            children: [
              DSText(
                data: titles[i],
                style: TextStyle(
                    fontSize: 18,
                    color: _goodsController.currentIndex == i
                        ? DSColors.color_27292B
                        : DSColors.color_858C96,
                    fontWeight: FontWeight.bold),
              ),
              if (_goodsController.currentIndex == i)
                Container(
                  height: 4,
                  width: 24,
                  margin: const EdgeInsets.only(top: 2),
                  decoration: BoxDecoration(
                    color: DSColors.primaryColor,
                    borderRadius: const BorderRadius.all(Radius.circular(2)),
                  ),
                )
            ],
          ),
        ));
      }

      return Positioned(
        top: MediaQuery.of(context).padding.top,
        child: Opacity(
          opacity: opacity,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                list[0],
                const SizedBox(
                  width: 24,
                ),
                list[1],
                const SizedBox(
                  width: 24,
                ),
                list[2],
              ],
            ),
          ),
        ),
      );
    });
  }

  @override
  double get maxExtent => maxHeight;

  @override
  double get minExtent => minHeight;

  @override
  bool shouldRebuild(SliverPersistentHeaderDelegate oldDelegate) => true;
}
