import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/address_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/bindings/goods_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/goods_info_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/shopping_cart_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/state_manager.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/stepper/stepper.dart';
import 'package:weclubbing_design/widgets/stepper/stepper_theme.dart';
import 'package:weclubbing_design/widgets/swipe/swipe.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_container_styles.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_indicator_styles.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_styles.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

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
  final _addressController = Get.find<AddressController>();

  /// 商品ID
  late String _goodsCode;

  final goodsInfo = GetGoodsInfoResponseData().obs;

  @override
  void initState() {
    super.initState();

    /// 商品编号
    _goodsCode = Get.parameters["code"] == null ? "" : Get.parameters["code"]!;

    if (_goodsCode.isEmpty) {
      DSToast.show(text: "错误的商品Code");
    } else {
      Future.delayed(Duration.zero, () {
        // _addressController.getCustomerAddressList();
        _goodsController.getGoodsInfoFromRemote(_goodsCode).then((value) {
          if (value.data?.goodsInfo != null) {
            goodsInfo(value.data!.goodsInfo);
          }
        });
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
                      crossAxisAlignment: CrossAxisAlignment.start,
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

  /// 商品信息
  Widget getGoodsMessage() {
    return Obx(() {
      final _goods = goodsInfo.value;

      if (_goods.title == null) {
        return Container();
      }

      /// 商品名称
      final _title = _goods.title ?? "";

      /// 活动时间
      final _timeNow = DateTime.now();
      final _timeService =
          DateTime.fromMillisecondsSinceEpoch(_goods.endTime ?? 0).toLocal();
      final difference = _timeService.difference(_timeNow);

      /// 有效时长
      final int days =
          difference.inDays > 0 ? difference.inDays : -difference.inDays;
      final _endTime =
          days > 365 ? "长期有效" : _timeService.format(format: "YYYY年MM月DD日HH:mm");

      /// 是否支持退货
      final _returnAble = _goods.product?.returnAble == 1 ? "支持退货" : "不可退货";

      /// 是否分享优惠
      final _shareTag = (_goods.discounPriceYuan ?? 0) > 0 ? "分享优惠" : "";

      /// 销售量
      final _totalNum = _goods.eventSales == null
          ? ""
          : "销售：${_goods.eventSales?.totalNum.toString() ?? "0"}";

      /// 违约金
      String _penalty = "";

      int? minDamagePrice;
      int? maxDamagePrice;
      int? damagePrice;

      int minPrice = (_goods.product?.skus ?? []).isNotEmpty
          ? ((_goods.product?.skus ?? [])[0].price ?? 0)
          : 0;
      int maxPrice = 0;

      for (final GetGoodsInfoResponseDataProductSkus sku
          in _goods.product?.skus ?? []) {
        if ((sku.damagePrice ?? 0) > (maxDamagePrice ?? 0)) {
          maxDamagePrice = sku.damagePrice;
        }
        if ((sku.damagePrice ?? 0) < (minDamagePrice ?? 0)) {
          minDamagePrice = sku.damagePrice;
        }
        if ((sku.price ?? 0) > maxPrice) {
          maxPrice = sku.price ?? 0;
        }
        if ((sku.price ?? 0) < minPrice) {
          minPrice = sku.price ?? 0;
        }
      }

      /// 折扣
      final String _price = (minPrice / 100).toDouble().toString();

      /// 原价
      final String _originalPrice = (_goods.product?.skus ?? []).length == 1
          ? ""
          : (minPrice == maxPrice)
              ? ""
              : maxPrice.toString();

      damagePrice = minDamagePrice;

      if (_goods.product?.typeCode == "deposit" &&
          _goods.product?.returnAble == 1 &&
          (minDamagePrice != null || maxDamagePrice != null)) {
        _penalty = "此商品包含违约金，如需退款，将被扣除违约金：¥$damagePrice";
      }

      final _bonus =
          ((_goods.bonus ?? 0) > 0 && _goods.typeCode == "universalRebate")
              ? "分享成交赚佣：￥${_goods.bonusYuan}"
              : "";

      /// 标签
      String _addressTypeStr = "";
      if (_goods.product?.typeCode != null) {
        switch (goodsInfo.value.product?.typeCode) {
          case "service":
            _addressTypeStr = "到店商品";
            break;
          case "logistics":
            _addressTypeStr = "物流商品";
            if (_goods.addressType == "user") {
              _addressTypeStr = "物流商品";
            } else if (_goods.addressType == "merchant") {
              _addressTypeStr = "到店商品";
            }
            break;
          case "virtual":
            _addressTypeStr = "虚拟商品";
            break;
          case "deposit":
            _addressTypeStr = "定金";
            break;
          case "estate":
            _addressTypeStr = "定金商品";
            break;
        }
      }

      return Container(
        padding: const EdgeInsets.only(left: 12, right: 12, top: 12),
        decoration: BoxDecoration(
            border:
                Border(bottom: BorderSide(width: 12, color: DSColors.color_E5)),
            color: DSColors.white),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  DSText(
                    data: "￥",
                    style:
                        TextStyle(color: DSColors.color_FF6300, fontSize: 12),
                  ),
                  DSText(
                    data: _price,
                    style:
                        TextStyle(color: DSColors.color_FF6300, fontSize: 18),
                  ),
                  const SizedBox(
                    width: 8,
                  ),
                  if (_originalPrice.isNotEmpty)
                    DSText(
                      data: "￥$_originalPrice",
                      style: TextStyle(
                          color: DSColors.black9,
                          fontSize: 12,
                          decoration: TextDecoration.lineThrough),
                    ),
                  Expanded(child: Container()),
                  DSText(
                    data: _endTime,
                    style: TextStyle(fontSize: 12, color: DSColors.black9),
                  ),
                ],
              ),
            ),
            if (_bonus.isNotEmpty)
              DSTagTheme(
                data: DSTagThemeData(
                  color: DSColors.color_FF6300.withOpacity(0.1),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                  titleStyle:
                      TextStyle(fontSize: 8, color: DSColors.color_FF6300),
                ),
                child: DSTag(
                  title: _bonus,
                  isFold: false,
                ),
              ),
            Container(
              padding: const EdgeInsets.only(top: 10, bottom: 10),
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
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                    child: Row(
                  children: [
                    Row(
                      children: (goodsInfo.value.tags ?? []).map((String tag) {
                        return Container(
                          margin: const EdgeInsets.only(right: 20),
                          child: Row(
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
                                data: tag,
                                style: TextStyle(
                                    fontSize: 12, color: DSColors.black9),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                    Container(
                      margin: const EdgeInsets.only(right: 20),
                      child: Row(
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
                            data: _addressTypeStr,
                            style:
                                TextStyle(fontSize: 12, color: DSColors.black9),
                          ),
                        ],
                      ),
                    ),
                    if (_shareTag.isNotEmpty)
                      Container(
                        margin: const EdgeInsets.only(right: 20),
                        child: Row(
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
                              data: _addressTypeStr,
                              style: TextStyle(
                                  fontSize: 12, color: DSColors.black9),
                            ),
                          ],
                        ),
                      ),
                  ],
                )),
                Row(
                  children: [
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
              ],
            ),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: DSColors.color_F2)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  DSTagTheme(
                    data: DSTagThemeData(
                      borderRadius: 4,
                      color: DSColors.color_F2,
                      titleStyle:
                          TextStyle(color: DSColors.black3, fontSize: 10),
                    ),
                    child: DSTag(
                      title: _returnAble,
                    ),
                  ),
                  if (_totalNum.isNotEmpty)
                    DSText(
                      data: _totalNum,
                      style: TextStyle(color: DSColors.black, fontSize: 10),
                    ),
                  if (_penalty.isNotEmpty)
                    DSText(
                      data: _penalty,
                      style: TextStyle(color: DSColors.black, fontSize: 10),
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
                  Expanded(child: Container()),
                  DSText(
                    data: "详情",
                    style: TextStyle(color: DSColors.black, fontSize: 12),
                  ),
                  Icon(
                    Icons.keyboard_arrow_right,
                    size: 15,
                    color: DSColors.black6,
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  /// 商品介绍
  Widget getGoodsIntroduce() {
    return Obx(() {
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
            if ((goodsInfo.value.description ?? "").isNotEmpty)
              DSText(
                data: goodsInfo.value.description,
                style: TextStyle(fontSize: 13, color: DSColors.black3),
              ),
          ],
        ),
      );
    });
  }

  /// 商品图片
  Widget getGoodsImages() {
    return Obx(() {
      List images = <dynamic>[];
      if (goodsInfo.value.fileJson != null) {
        final Map map = json.decode(goodsInfo.value.fileJson ?? "") as Map;
        images = map["longPicture"] == null
            ? <dynamic>[]
            : map["longPicture"] as List;
      }

      return Container(
        decoration: BoxDecoration(
          border:
              Border(bottom: BorderSide(width: 12, color: DSColors.color_E5)),
        ),
        child: Column(
          children: images.asMap().keys.map((index) {
            return Image.network(
              images[index].toString(),
              width: MediaQuery.of(context).size.width,
            );
          }).toList(),
        ),
      );
    });
  }

  /// 收货人
  Widget getAddress() {
    return Obx(() {
      /// 收货人
      final String name =
          _addressController.customerChooseAddress.linkman ?? "";

      /// 手机
      final String phone = _addressController.customerChooseAddress.phone ?? "";

      /// 地址
      final String address =
          _addressController.customerChooseAddress.address ?? "";

      /// 是否支持退货
      final _returnAble =
          goodsInfo.value.product?.returnAble == 1 ? "支持退货退款" : "不支持退货退款";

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
                  onPress: () {
                    Get.toNamed<dynamic>(
                      AddressPageKeys.receivingAddressPage,
                    );
                  },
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
                  ),
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Column(
                children: [
                  Row(
                    children: [
                      DSText(
                        data: name,
                        style: TextStyle(
                            color: DSColors.black,
                            fontSize: 14,
                            fontWeight: FontWeight.bold),
                      ),
                      DSText(
                        data: phone,
                        style: TextStyle(
                            color: DSColors.black,
                            fontSize: 14,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: DSText(
                          data: address,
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
                  data: _returnAble,
                  style: TextStyle(fontSize: 14, color: DSColors.black),
                )
              ],
            )
          ],
        ),
      );
    });
  }

  /// 商品规格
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

  /// 备注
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

  /// 支付相关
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

  /// 会员充值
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

  ///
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

  /// 操作
  Widget getAction() {
    return Obx(() {
      if (_goodsController.isEnd) {
        return DSTouchable(
          onPress: () {
            Get.toNamed<dynamic>(OrderPageKeys.orderList);
          },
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
                          child: DSTouchable(
                            onPress: () {
                              showAttr();
                            },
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

  /// 弹出购物车
  void showAttr() {
    final Widget content = Container(
      height: MediaQuery.of(context).size.height * 0.6,
      width: MediaQuery.of(context).size.width,
      color: Colors.transparent,
      child: Column(
        children: [
          SizedBox(
            height: 100,
            child: Stack(
              children: [
                Container(
                  height: 80,
                  margin: const EdgeInsets.only(top: 20),
                  padding: const EdgeInsets.only(left: 128, right: 16),
                  decoration: BoxDecoration(
                    color: DSColors.white,
                    borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(12),
                        topLeft: Radius.circular(12)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: DSText(
                              data: "￥1000",
                              style: TextStyle(
                                  color: DSColors.color_FF6300, fontSize: 14),
                            ),
                          ),
                          DSTouchable(
                            onPress: () {
                              Navigator.pop(context);
                            },
                            child: Icon(
                              Icons.close,
                              size: 25,
                              color: DSColors.black3,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 2,
                      ),
                      DSText(
                        data: "库存999",
                        style: TextStyle(color: DSColors.black6, fontSize: 8),
                      ),
                      const SizedBox(
                        height: 3,
                      ),
                      DSText(
                        data: "已满18周岁-件",
                        style: TextStyle(color: DSColors.black, fontSize: 10),
                      ),
                    ],
                  ),
                ),
                Positioned(
                    left: 16,
                    top: 0,
                    child: ClipRRect(
                      borderRadius: const BorderRadius.all(Radius.circular(5)),
                      child: Image.network(
                        "http://n.sinaimg.cn/sinacn20190510s/87/w1080h607/20190510/0017-hwsffzc3790152.jpg",
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                      ),
                    ))
              ],
            ),
          ),
          Expanded(
            child: Container(
              color: DSColors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(
                      height: 55,
                      child: Row(
                        children: [
                          DSText(
                            data: "适用人群",
                            style:
                                TextStyle(color: DSColors.black3, fontSize: 14),
                          ),
                          const SizedBox(
                            width: 12,
                          ),
                          Expanded(
                              child: Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: ["", "", ""].asMap().keys.map((index) {
                              return DSTagTheme(
                                data: DSTagThemeData(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6, vertical: 3),
                                  color: DSColors.color_F8,
                                  titleStyle: TextStyle(
                                      fontSize: 12,
                                      color: DSColors.primaryColor),
                                ),
                                child: DSTag(
                                  title: "我是规格",
                                ),
                              );
                            }).toList(),
                          ))
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 55,
                      child: Row(
                        children: [
                          DSText(
                            data: "默认",
                            style:
                                TextStyle(color: DSColors.black3, fontSize: 14),
                          ),
                          const SizedBox(
                            width: 12,
                          ),
                          Expanded(
                              child: Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: ["", "", ""].asMap().keys.map((index) {
                              return DSTagTheme(
                                data: DSTagThemeData(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6, vertical: 3),
                                  color: DSColors.color_F8,
                                  titleStyle: TextStyle(
                                      fontSize: 12,
                                      color: DSColors.primaryColor),
                                ),
                                child: DSTag(
                                  title: "件",
                                ),
                              );
                            }).toList(),
                          ))
                        ],
                      ),
                    ),
                    Container(
                      height: 50,
                      decoration: BoxDecoration(
                        border: Border(
                          top: BorderSide(
                            color: DSColors.color_F8,
                          ),
                          bottom: BorderSide(
                            color: DSColors.color_F8,
                          ),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          DSText(
                            data: "购买数量",
                            style: TextStyle(
                                fontSize: 18,
                                color: DSColors.black,
                                fontWeight: FontWeight.bold),
                          ),
                          DSStepperTheme(
                            data: DSStepperThemeData(
                              contentHeight: 25,
                              contentWidth: 40,
                            ),
                            child: DSStepper(
                              change: (value) {},
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.only(
                top: 10,
                left: 12,
                right: 12,
                bottom: MediaQuery.of(context).padding.bottom),
            decoration: BoxDecoration(
              border:
                  Border(top: BorderSide(width: 8, color: DSColors.color_E5)),
              color: DSColors.white,
            ),
            child: DSTouchable(
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  color: DSColors.primaryColor,
                  borderRadius: const BorderRadius.all(Radius.circular(6)),
                ),
                child: Center(
                  child: DSText(
                    data: "加入购物车",
                    style: TextStyle(fontSize: 14, color: DSColors.white),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );

    showMaterialModalBottomSheet<dynamic>(
        context: context,
        backgroundColor: Colors.transparent,
        builder: (BuildContext context) {
          return content;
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

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value:
          opacity == 1 ? SystemUiOverlayStyle.dark : SystemUiOverlayStyle.light,
      child: Container(
        height: maxHeight,
        color: Colors.white,
        alignment: Alignment.center,
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (shrinkOffset <= maxHeight - 100)
              getSwiper(context, shrinkOffset),
            getNav(context, opacity),
            getTabBar(context, opacity),
          ],
        ),
      ),
    );
  } // 头部展示

  /// 商品轮播
  Widget getSwiper(BuildContext context, double shrinkOffset) {
    final String _imageKey =
        Get.parameters["image"] == null ? "" : Get.parameters["image"]!;

    return Obx(() {
      final _goods = _goodsController.goodsInfoMap[goodsCode]?.goodsInfo;

      if (_goods == null) {
        return SizedBox(
          width: MediaQuery.of(context).size.width,
          height: maxHeight,
          child: Hero(
            tag: _imageKey,
            child: Image.network(
              _imageKey,
              height: MediaQuery.of(context).size.width,
              fit: BoxFit.cover,
            ),
          ),
        );
      }

      final Map _goodsImages = json.decode(
        _goods.fileJson.toString(),
      ) as Map;
      final List images = _goodsImages["illustration"] as List;

      return Opacity(
        opacity: 1 - shrinkOffset / maxHeight,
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
      );
      // return Container();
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
                DSTouchable(
                  onPress: () {
                    Get.toNamed<dynamic>(GoodsPageKeys.shoppingCartPage);
                  },
                  child: DSBadge(
                    content:
                        Get.find<ShoppingCartController>().dataList.isNotEmpty
                            ? Get.find<ShoppingCartController>()
                                .dataList
                                .length
                                .toString()
                            : "",
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(50)),
                          color: opacity == 1
                              ? DSColors.white
                              : DSColors.black.withOpacity(0.5)),
                      child: Center(
                        child: DSIcon(
                          icon: Iconfont.iconShoppingCart,
                          size: 20,
                          color: opacity == 1 ? DSColors.black : DSColors.white,
                        ),
                      ),
                    ),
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
