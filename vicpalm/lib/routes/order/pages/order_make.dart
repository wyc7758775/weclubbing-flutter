import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/address_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/shopping_cart_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/bindings/order_take_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_make_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/cart_logistics_temple_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/cart_submit_price_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/pages/third_party_pay_popups.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/order/bindings/order_take_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';

import 'package:weclubbing_theme/weclubbing_theme.dart';

@GetXRouteGetPage(name: OrderPageKeys.orderMake, binding: OrderTakeBinding)

/// 下单 订单支付
class OrderTake extends StatefulWidget {
  /// 构造
  const OrderTake({Key? key}) : super(key: key);

  @override
  _OrderTakeState createState() => _OrderTakeState();
}

class _OrderTakeState extends State<OrderTake> {
  final _orderTackController = Get.find<OrderMakeController>();
  final _addressController = Get.find<AddressController>();
  var totalFinalPrice = 0.00.obs;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if (Get.arguments != null) {
      _orderTackController.chooseList =
          Get.arguments as List<ShoppingCartEntity>;

      ///初始化一下优惠券和物流数据
      _orderTackController.initData();
    } else {
      DSToast.show(text: "错误的操作");
    }
  }

  ///  灰色价格字体样式
  TextStyle get hit => TextStyle(fontSize: 12, color: DSColors.black9);

  ///  小标题字体样式
  TextStyle get title1 => TextStyle(fontSize: 12, color: DSColors.color_27292B);

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: "订单支付",
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
                    child: Column(
                      children: [
                        if (_orderTackController.useLogistics) getAddress(),
                        const SizedBox(
                          height: 10,
                        ),
                        getPayType(),
                        const SizedBox(
                          height: 10,
                        ),
                        getGoods(),
                        getOrderMoney(),
                        const SizedBox(
                          height: 10,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              getAction(),
            ],
          ),
        ));
  }

  /// 地址
  Widget getAddress() {
    return DSTouchable(
      onPress: () {
        Get.toNamed<dynamic>(AddressPageKeys.receivingAddressPage);
      },
      child: Obx(() {
        final _address = _addressController.customerChooseAddress;

        /// 收货人
        final String linkman =
            "${_address.linkman ?? ""}  ${_address.phone ?? ""}";

        /// 地址
        final String address = _address.address ?? "";
        return Container(
          padding:
              const EdgeInsets.only(top: 15, bottom: 15, left: 15, right: 12),
          decoration: BoxDecoration(
            color: DSColors.white,
            borderRadius: const BorderRadius.all(Radius.circular(12)),
          ),
          child: Row(
            children: [
              DSImage.asset("assets/images/icon_address@3x.png",
                  width: 20, height: 20),
              const SizedBox(
                width: 12,
              ),
              _address.linkman == "" || _address.linkman == null
                  ? Text(
                      "请添加收货地址",
                      style: TextStyle(
                          fontSize: 15,
                          color: DSColors.black,
                          fontWeight: FontWeight.bold),
                    )
                  : Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          DSText(
                            data: linkman,
                            style: TextStyle(
                                fontSize: 16,
                                color: DSColors.black3,
                                fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: DSText(
                                  data: address,
                                  maxLines: 2,
                                  style: TextStyle(
                                      color: DSColors.black3, fontSize: 14),
                                ),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
              _address.linkman == "" || _address.linkman == null
                  ? Container()
                  : Icon(
                      Icons.keyboard_arrow_right,
                      size: 20,
                      color: DSColors.black9,
                    ),
            ],
          ),
        );
      }),
    );
  }

  /// 支付方式
  Widget getPayType() {
    return Container(
      height: 48,
      padding: const EdgeInsets.only(left: 12, right: 12),
      decoration: BoxDecoration(
          color: DSColors.white, borderRadius: BorderRadius.circular(12.0)),
      alignment: Alignment.center,
      child: const ThirdPartyPayPopups(),
    );
  }

  /// 商品
  Widget getGoods() {
    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: _orderTackController.chooseList.asMap().keys.map((index) {
          final entity = _orderTackController.chooseList[index];
          final String companyImage = entity.storePic ?? "";
          final String companyName = entity.storeName ?? "";
          final storePrice = _orderTackController
              .totalPriceMap[entity.storeCode] as CartSubmitPriceEntity;
          final totalOrigin = Util.getPriceInFen2yuan(
              (storePrice.totalOrigin ?? "0").toString());
          final totalLogistics = Util.getPriceInFen2yuan(
              (storePrice.totalLogistics ?? "0").toString());
          final totalDiscount = Util.getPriceInFen2yuan(
              (storePrice.totalDiscount ?? "0").toString());
          final vipDiscount = Util.getPriceInFen2yuan(
              (storePrice.vipDicount ?? "0").toString());
          final totalPrice = Util.getPriceInFen2yuan(
              (storePrice.totalPrice ?? "0").toString());

          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(12)),
              color: DSColors.white,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DSTouchable(
                  onPress: () {
                    toCompany(entity.storeCode ?? "");
                  },
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: Image.network(
                          companyImage,
                          width: 20,
                          height: 20,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      Expanded(
                          child: Text(
                        companyName,
                        style: TextStyle(fontSize: 12, color: DSColors.black),
                      )),
                      Icon(
                        Icons.keyboard_arrow_right,
                        size: 20,
                        color: DSColors.black9,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                getGoodsView("定金商品", entity.depositItems,
                    _orderTackController.logisticsTemple),
                getGoodsView("物流商品", entity.logisticsItems,
                    _orderTackController.logisticsTemple),
                getGoodsView("到店商品", entity.serviceItems,
                    _orderTackController.logisticsTemple,
                    isService: true),
                getGoodsView("虚拟商品", entity.virtualItems,
                    _orderTackController.logisticsTemple),
                getGoodsView("生鲜商品", entity.freshItems,
                    _orderTackController.logisticsTemple),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DSText(
                      data: "商品原价",
                      style: TextStyle(color: DSColors.black3, fontSize: 12),
                    ),
                    Text(
                      // "￥${(priceTotal / 100).toDouble().toString()}",
                      "￥$totalOrigin",
                      style: TextStyle(color: DSColors.black9, fontSize: 12),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 24,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "分享优惠",
                      style: TextStyle(color: DSColors.black3, fontSize: 12),
                    ),
                    Text(
                      "￥$totalDiscount",
                      style: TextStyle(color: DSColors.black9, fontSize: 12),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 24,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "物流运费",
                      style: TextStyle(color: DSColors.black3, fontSize: 12),
                    ),
                    Text(
                      "￥$totalLogistics",
                      style: TextStyle(color: DSColors.black9, fontSize: 12),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 24,
                ),
                DSTouchable(
                  onPress: () {},
                  child: Row(
                    children: [
                      Icon(
                        Iconfont.iconRedEnvelopes,
                        color: DSColors.color_FF6300,
                        size: 20,
                      ),
                      Expanded(
                        child: Text(
                          "使用券",
                          style:
                              TextStyle(color: DSColors.black3, fontSize: 12),
                        ),
                      ),
                      Obx(() {
                        final vipCoupon =
                            _orderTackController.vipCouponMap[entity.storeCode];
                        if (vipCoupon != null &&
                            vipCoupon.couponList.isNotEmpty) {
                          if (vipCoupon.couponPrice == 0) {
                            return DSTouchable(
                              onPress: () {
                                Get.toNamed<dynamic>(
                                    MemberCardManagerKeys.ticketListPage,
                                    parameters: {
                                      "select": "true",
                                      "id": "0",
                                      "storeCode": entity.storeCode ?? "",
                                      "price": vipDiscount,
                                      "provinceCode": _addressController
                                              .customerAddress.provinceCode ??
                                          ""
                                    },
                                    arguments: (dynamic v) {});
                              },
                              child: DSImage.asset(
                                'assets/images/allow_coupon@3x.png',
                                height: 24,
                                width: 86,
                              ),
                            );
                          } else {
                            return DSTouchable(
                              onPress: () {
                                Get.toNamed<dynamic>(
                                    MemberCardManagerKeys.ticketListPage,
                                    parameters: {
                                      "select": "true",
                                      "id": "0",
                                      "storeCode": entity.storeCode ?? "",
                                      "price": vipDiscount,
                                      "provinceCode": _addressController
                                              .customerAddress.provinceCode ??
                                          ""
                                    },
                                    arguments: (dynamic v) {});
                              },
                              child: Text(
                                "-￥$vipDiscount",
                                style: TextStyle(
                                    color: DSColors.black9, fontSize: 12),
                              ),
                            );
                          }
                        } else {
                          return Text('暂无符合条件的优惠券',
                              style: TextStyle(
                                  fontSize: 12, color: DSColors.black9));
                        }
                      }),
                      Icon(
                        Icons.keyboard_arrow_right,
                        size: 20,
                        color: DSColors.black9,
                      ),
                    ],
                  ),
                ),
                Container(
                  color: DSColors.borderColor,
                  height: 1,
                  margin: const EdgeInsets.only(top: 12, bottom: 12),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DSText(
                      data: "商家商品小计",
                      style: TextStyle(color: DSColors.black3, fontSize: 14),
                    ),
                    DSText(
                      data: "￥$totalPrice",
                      style: TextStyle(color: DSColors.black3, fontSize: 16),
                    ),
                  ],
                ),
              ],
            ),
          );
        }).toList(),
      );
    });
  }

  Widget getGoodsView(String title, List<ShoppingCartItems> items,
      Map<String, CartLogisticsTempleEntity> logisticsTemple,
      {bool isService = false}) {
    bool delivery = true;
    if (items.length == 1 &&
        items[0].productTypeCode == "logistics" &&
        items[0].productCode != "" &&
        logisticsTemple[items[0].productCode] != null &&
        logisticsTemple[items[0].productCode]!.delivery != null) {
      delivery = logisticsTemple[items[0].productCode]!.delivery ?? false;
    }
    return items.isEmpty
        ? Container()
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DSText(
                data: title,
                style: TextStyle(fontSize: 12, color: DSColors.main_color_blue),
              ),
              const SizedBox(
                height: 20,
              ),
              if (items.length == 1)
                getSingleGoods(items[0], delivery)
              else
                getWrapGoods(items, logisticsTemple),
              const SizedBox(height: 20),
              if (isService)
                Row(
                  children: [
                    Expanded(
                        child: DSText(
                      data: "到店商品地址",
                      style: TextStyle(
                          color: DSColors.black,
                          fontSize: 14,
                          fontWeight: FontWeight.bold),
                    )),
                    DSText(
                      data: "查看",
                      style: TextStyle(color: DSColors.black9, fontSize: 12),
                    ),
                    Icon(
                      Icons.keyboard_arrow_right,
                      size: 20,
                      color: DSColors.black9,
                    ),
                  ],
                ),
              if (isService) const SizedBox(height: 20),
            ],
          );
  }

  /// 获取单个商品
  Widget getSingleGoods(ShoppingCartItems items, bool delivery) {
    return IntrinsicHeight(
      child: Row(
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(3)),
                child: Image.network(
                  items.eventFileJson ?? "",
                  width: 70,
                  height: 70,
                  fit: BoxFit.cover,
                ),
              ),
              if (delivery == false)
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(3),
                      color: DSColors.black.withOpacity(0.4)),
                  child: Center(
                    child: Text(
                      "不支持配送",
                      style: TextStyle(
                          color: DSColors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.normal),
                    ),
                  ),
                )
            ],
          ),
          const SizedBox(
            width: 8,
          ),
          Expanded(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Expanded(
                    child: DSText(
                      data: items.eventName ?? "",
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: DSColors.black),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              DSText(
                data: items.skuName,
                style: TextStyle(color: DSColors.black9, fontSize: 10),
              ),
              Row(
                children: [
                  DSText(
                    data: "￥",
                    style: TextStyle(fontSize: 8, color: DSColors.color_FFB74D),
                  ),
                  Expanded(
                    child: DSText(
                      data: ((items.price ?? 0) / 100).toDouble().toString(),
                      style:
                          TextStyle(fontSize: 13, color: DSColors.color_FFB74D),
                    ),
                  ),
                  DSText(
                    data: "x${items.num ?? 1}",
                    style: TextStyle(fontSize: 8, color: DSColors.black9),
                  ),
                ],
              )
            ],
          ))
        ],
      ),
    );
  }

  /// 多商品省略组合
  Widget getWrapGoods(List<ShoppingCartItems> items,
      Map<String, CartLogisticsTempleEntity> logisticsTemple) {
    return DSTouchable(
      onPress: () {
        showGoodsList(items, logisticsTemple);
      },
      child: SizedBox(
        height: 70,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Wrap(
                clipBehavior: Clip.hardEdge,
                spacing: 10,
                children: items.map((item) {
                  return Stack(
                    children: [
                      ClipRRect(
                        borderRadius:
                            const BorderRadius.all(Radius.circular(3)),
                        child: Image.network(
                          item.eventFileJson ?? "",
                          width: 70,
                          height: 70,
                          fit: BoxFit.cover,
                        ),
                      ),
                      if (logisticsTemple[item.productCode] != null &&
                          logisticsTemple[item.productCode]!.delivery == false)
                        Container(
                          width: 70,
                          height: 70,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(3),
                              color: DSColors.black.withOpacity(0.4)),
                          child: Center(
                            child: Text(
                              "不支持配送",
                              style: TextStyle(
                                  color: DSColors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.normal),
                            ),
                          ),
                        )
                    ],
                  );
                }).toList(),
              ),
            ),
            Row(
              children: [
                DSText(
                  data: "共${items.length}件",
                  style: TextStyle(fontSize: 8, color: DSColors.black),
                ),
                Icon(
                  Icons.more_horiz,
                  color: DSColors.blue,
                  size: 15,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  /// 金额
  Widget getOrderMoney() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      height: 140,
      decoration: BoxDecoration(
        color: DSColors.white,
        borderRadius: const BorderRadius.all(Radius.circular(12)),
      ),
      child: Obx(() {
        double totalOrigin = 0;
        double totalLogistics = 0;
        double totalDiscount = 0;
        double vipDiscount = 0;
        final storePrice = _orderTackController.totalFinalPriceMap.value;
        totalOrigin = storePrice.totalOrigin!;
        totalLogistics = storePrice.totalLogistics!;
        totalDiscount = storePrice.totalDiscount!;
        vipDiscount = storePrice.vipDicount!;

        final totalOriginString =
            Util.getPriceInFen2yuan(totalOrigin.toString());
        final totalLogisticsString =
            Util.getPriceInFen2yuan(totalLogistics.toString());
        final totalDiscountString =
            Util.getPriceInFen2yuan(totalDiscount.toString());
        final vipDiscountString =
            Util.getPriceInFen2yuan(vipDiscount.toString());
        return Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DSText(
                  data: "总商品原价",
                  style: TextStyle(color: DSColors.black3, fontSize: 14),
                ),
                DSText(
                  data: "￥$totalOriginString",
                  style: TextStyle(fontSize: 16, color: DSColors.black3),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DSText(
                  data: "总分享优惠",
                  style: TextStyle(color: DSColors.black3, fontSize: 14),
                ),
                DSText(
                  data: "￥-$totalDiscountString",
                  style: TextStyle(fontSize: 16, color: DSColors.black3),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DSText(
                  data: "总会员优惠",
                  style: TextStyle(color: DSColors.black3, fontSize: 14),
                ),
                DSText(
                  data: "￥-$vipDiscountString",
                  style: TextStyle(fontSize: 16, color: DSColors.black3),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DSText(
                  data: "总物流运费",
                  style: TextStyle(color: DSColors.black3, fontSize: 14),
                ),
                DSText(
                  data: "￥$totalLogisticsString",
                  style: TextStyle(fontSize: 16, color: DSColors.black3),
                ),
              ],
            ),
          ],
        );
      }),
    );
  }

  /// 展示商品列表
  void showGoodsList(List<ShoppingCartItems> items,
      Map<String, CartLogisticsTempleEntity> logisticsTemple) {
    final Widget content = Container(
      padding: EdgeInsets.only(
          left: 12, right: 12, bottom: MediaQuery.of(context).padding.bottom),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
            topRight: Radius.circular(8), topLeft: Radius.circular(8)),
        color: DSColors.white,
      ),
      height: MediaQuery.of(context).size.height / 2,
      child: Column(
        children: [
          SizedBox(
            height: 60,
            child: Row(
              children: [
                DSText(
                  data: "商品清单",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: DSColors.black),
                ),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: DSText(
                    data: "共${items.length}件",
                    style: TextStyle(fontSize: 10, color: DSColors.black3),
                  ),
                ),
                DSTouchable(
                    onPress: () {
                      Navigator.pop(context);
                    },
                    child: Icon(
                      Icons.close,
                      color: DSColors.black,
                      size: 20,
                    )),
              ],
            ),
          ),
          Expanded(
            child: MediaQuery.removePadding(
              removeTop: true,
              removeBottom: true,
              context: context,
              child: ListView.builder(
                itemCount: items.length,
                itemBuilder: (BuildContext context, int index) {
                  final productCode = items[index].productCode;

                  if (logisticsTemple[productCode] != null) {
                    final temple = logisticsTemple[productCode]
                        as CartLogisticsTempleEntity;
                    return getGoodsItem(items[index], temple);
                  } else {
                    return getGoodsItem(
                        items[index], CartLogisticsTempleEntity());
                  }
                },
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

  Widget getGoodsItem(
      ShoppingCartItems item, CartLogisticsTempleEntity temple) {
    String text = "运费:包邮";
    if (temple.delivery != null && temple.delivery == false) {
      text = "不支持配送";
    } else if (temple.deliveryPrice != null && temple.delivery == true) {
      if (temple.deliveryPrice == 0) {
        text = "运费:包邮";
      } else {
        text = "运费:" + Util.getPriceInFen2yuan(temple.deliveryPrice.toString());
      }
    }
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      child: IntrinsicHeight(
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(4)),
              child: Image.network(
                item.eventFileJson ?? "",
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(
              width: 8,
            ),
            Expanded(
                child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: DSText(
                        data: item.eventName,
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: DSColors.black),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                DSText(
                  data: item.skuName,
                  style: TextStyle(
                    fontSize: 8,
                    color: DSColors.black9,
                  ),
                ),
                Row(
                  children: [
                    DSText(
                      data: "￥",
                      style: TextStyle(fontSize: 8, color: DSColors.red),
                    ),
                    Expanded(
                      child: DSText(
                        data: ((item.price ?? 0) / 100).toDouble().toString(),
                        style: TextStyle(
                            fontSize: 14, color: DSColors.color_FF6300),
                      ),
                    ),
                    if (item.productTypeCode == "logistics")
                      DSText(
                        data: text,
                        style: TextStyle(color: DSColors.blue, fontSize: 10),
                      ),
                  ],
                )
              ],
            ))
          ],
        ),
      ),
    );
  }

  /// 操作
  Widget getAction() {
    return Container(
      color: DSColors.white,
      child: Column(
        children: [
          DSTouchable(
            onPress: () {
              if (_orderTackController.allowDeductionBalance > 0) {
                _orderTackController.useDiscount =
                    !_orderTackController.useDiscount;
              } else {
                DSToast.show(text: "无可用预充值抵扣");
              }
            },
            child: Container(
              height: 50,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: DSColors.color_F2)),
              ),
              child: Obx(() {
                return Row(
                  children: [
                    if (_orderTackController.useDiscount)
                      Icon(
                        Icons.check_circle_outline,
                        color: DSColors.primaryColor,
                      )
                    else
                      Icon(
                        Icons.radio_button_unchecked,
                        color: DSColors.color_E5,
                      ),
                    const SizedBox(
                      width: 5,
                    ),
                    Expanded(
                      child: DSText(
                        data: "使用会员卡已充值抵扣",
                        style: TextStyle(color: DSColors.black3, fontSize: 12),
                      ),
                    ),
                    if (_orderTackController.allowDeductionBalance > 0)
                      DSText(
                        data:
                            "￥${Util.getPriceInFen2yuan(_orderTackController.allowDeductionBalance.toString())}",
                        style: TextStyle(color: DSColors.black9, fontSize: 12),
                      )
                    else
                      DSText(
                        data: "无可用预充值抵扣",
                        style: TextStyle(color: DSColors.black9, fontSize: 12),
                      )
                  ],
                );
              }),
            ),
          ),
          Container(
            height: 50,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                Expanded(child: Obx(() {
                  final storePrice =
                      _orderTackController.totalFinalPriceMap.value;
                  double total = storePrice.totalPrice!;

                  final totalPrice = Util.getPriceInFen2yuan(total.toString());
                  return Row(
                    children: [
                      DSText(
                        data: "需支付",
                        style: TextStyle(color: DSColors.black9, fontSize: 12),
                      ),
                      DSText(
                        data: "￥$totalPrice",
                        style: TextStyle(
                            fontSize: 15, color: DSColors.main_color_blue),
                      ),
                    ],
                  );
                })),
                Expanded(child: Container()),
                Expanded(
                  child: DSTouchable(
                    onPress: () {
                      //_orderTackController.getVipCoupon();
                      _orderTackController.submitCart();
                    },
                    child: Container(
                      height: 36,
                      decoration: BoxDecoration(
                        color: DSColors.main_color_blue,
                        borderRadius:
                            const BorderRadius.all(Radius.circular(20)),
                      ),
                      alignment: Alignment.center,
                      child: Center(
                        child: Text(
                          "立即支付",
                          style: TextStyle(color: DSColors.white, fontSize: 14),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void toCompany(String code) {
    Get.toNamed<dynamic>(CompanyPageKeys.companyDetailsPage, arguments: code);
  }
}
