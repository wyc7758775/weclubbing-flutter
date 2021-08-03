import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/address_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/order/bindings/order_take_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_make_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

@GetXRouteGetPage(name: OrderPageKeys.orderMake, binding: OrderTakeBinding)

/// 下单
class OrderTake extends StatefulWidget {
  /// 构造
  const OrderTake({Key? key}) : super(key: key);

  @override
  _OrderTakeState createState() => _OrderTakeState();
}

class _OrderTakeState extends State<OrderTake> {
  final _orderTackController = Get.find<OrderMakeController>();
  final _addressController = Get.find<AddressController>();

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        appBarColor: DSColors.white,
        leadingColor: DSColors.black,
        titleStyle: TextStyle(color: DSColors.black),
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
                        getAddress(),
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
    return Obx(() {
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
            Icon(
              Icons.location_on_outlined,
              color: DSColors.primaryColor,
              size: 20,
            ),
            const SizedBox(
              width: 20,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DSText(
                    data: linkman,
                    style: TextStyle(
                        fontSize: 14,
                        color: DSColors.black,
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
                          style:
                              TextStyle(color: DSColors.black3, fontSize: 12),
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
            Icon(
              Icons.keyboard_arrow_right,
              size: 20,
              color: DSColors.black9,
            ),
          ],
        ),
      );
    });
  }

  /// 支付方式
  Widget getPayType() {
    return DSTouchable(
      onPress: () {},
      child: Container(
        padding:
            const EdgeInsets.only(top: 15, bottom: 15, left: 15, right: 12),
        decoration: BoxDecoration(
          color: DSColors.white,
          borderRadius: const BorderRadius.all(Radius.circular(12)),
        ),
        child: Row(
          children: [
            Expanded(
                child: DSText(
              data: "支付方式",
              style: TextStyle(color: DSColors.black, fontSize: 14),
            )),
            Icon(
              DSIcons.wechat,
              color: DSColors.green,
            ),
            const SizedBox(
              width: 8,
            ),
            DSText(
              data: "微信支付",
              style: TextStyle(color: DSColors.black3, fontSize: 12),
            ),
            const SizedBox(
              width: 3,
            ),
            Icon(
              Icons.keyboard_arrow_right,
              color: DSColors.black6,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  /// 商品
  Widget getGoods() {
    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: _orderTackController.chooseList.asMap().keys.map((index) {
          final entity = _orderTackController.chooseList[index];
          String companyImage = entity.storePic ?? "";
          String companyName = entity.storeName ?? "";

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
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(3),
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
                        child: DSText(
                      data: companyName,
                      style: TextStyle(
                          fontSize: 12,
                          color: DSColors.black,
                          fontWeight: FontWeight.bold),
                    )),
                    Icon(
                      Icons.keyboard_arrow_right,
                      size: 20,
                      color: DSColors.black9,
                    ),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                DSText(
                  data: "定金商品",
                  style: TextStyle(fontSize: 12, color: DSColors.blue),
                ),
                const SizedBox(
                  height: 20,
                ),
                getWrapGoods(showFreight: false),
                const SizedBox(
                  height: 20,
                ),
                DSText(
                  data: "物流商品",
                  style: TextStyle(fontSize: 12, color: DSColors.blue),
                ),
                const SizedBox(
                  height: 20,
                ),
                if (index == 0) getSingleGoods() else getWrapGoods(),
                const SizedBox(
                  height: 12,
                ),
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
                      data: "￥33.00",
                      style: TextStyle(color: DSColors.black9, fontSize: 12),
                    ),
                    Icon(
                      Icons.keyboard_arrow_right,
                      size: 20,
                      color: DSColors.black9,
                    ),
                  ],
                ),
                const SizedBox(
                  height: 28,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DSText(
                      data: "商品原价",
                      style: TextStyle(color: DSColors.black9, fontSize: 12),
                    ),
                    DSText(
                      data: "￥33.00",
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
                    DSText(
                      data: "分享优惠",
                      style: TextStyle(color: DSColors.black9, fontSize: 12),
                    ),
                    DSText(
                      data: "暂无任何优惠",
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
                    DSText(
                      data: "物流运费",
                      style: TextStyle(color: DSColors.black9, fontSize: 12),
                    ),
                    DSText(
                      data: "￥0.00",
                      style: TextStyle(color: DSColors.black9, fontSize: 12),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 24,
                ),
                Row(
                  children: [
                    Icon(
                      Iconfont.iconRedEnvelopes,
                      color: DSColors.color_FF6300,
                      size: 20,
                    ),
                    Expanded(
                      child: DSText(
                        data: "使用券",
                        style: TextStyle(color: DSColors.black3, fontSize: 12),
                      ),
                    ),
                    DSText(
                      data: "-￥10.00",
                      style:
                          TextStyle(color: DSColors.color_FF6300, fontSize: 12),
                    ),
                    Icon(
                      Icons.keyboard_arrow_right,
                      size: 20,
                      color: DSColors.black9,
                    ),
                  ],
                ),
                const SizedBox(
                  height: 28,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DSText(
                      data: "商家商品小计",
                      style: TextStyle(color: DSColors.black3, fontSize: 14),
                    ),
                    DSText(
                      data: "￥10.00",
                      style:
                          TextStyle(color: DSColors.color_FFB74D, fontSize: 14),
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

  /// 获取单个商品
  Widget getSingleGoods() {
    return IntrinsicHeight(
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(3)),
            child: Image.network(
              "http://n.sinaimg.cn/sinacn20190510s/87/w1080h607/20190510/0017-hwsffzc3790152.jpg",
              width: 70,
              height: 70,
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
                      data: "我是商品名字我是商品名字我是商品名字我是商品名字我是商品名字我是商品名字",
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
                data: "我是规格",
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
                      data: "11.00",
                      style:
                          TextStyle(fontSize: 13, color: DSColors.color_FFB74D),
                    ),
                  ),
                  DSText(
                    data: "x3",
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
  Widget getWrapGoods({bool showFreight = true}) {
    return DSTouchable(
      onPress: () {
        showGoodsList(showFreight: showFreight);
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
                children:
                    <String>["", "", "", "", "", "", ""].asMap().keys.map((i) {
                  return ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(3)),
                    child: Image.network(
                      "http://n.sinaimg.cn/sinacn20190510s/87/w1080h607/20190510/0017-hwsffzc3790152.jpg",
                      width: 70,
                      height: 70,
                      fit: BoxFit.cover,
                    ),
                  );
                }).toList(),
              ),
            ),
            Row(
              children: [
                DSText(
                  data: "共7件",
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
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              DSText(
                data: "总商品原价",
                style: TextStyle(
                  color: DSColors.black3,
                  fontSize: 14,
                ),
              ),
              DSText(
                data: "￥383.00",
                style: TextStyle(fontSize: 14, color: DSColors.color_FFB74D),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              DSText(
                data: "总分享优惠",
                style: TextStyle(
                  color: DSColors.black3,
                  fontSize: 14,
                ),
              ),
              DSText(
                data: "￥-0.00",
                style: TextStyle(fontSize: 14, color: DSColors.black9),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              DSText(
                data: "总物流运费",
                style: TextStyle(
                  color: DSColors.black3,
                  fontSize: 14,
                ),
              ),
              DSText(
                data: "￥0.00",
                style: TextStyle(fontSize: 14, color: DSColors.black9),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// 展示商品列表
  void showGoodsList({bool showFreight = true}) {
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
                    data: "共7件",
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
                itemCount: 5,
                itemBuilder: (BuildContext context, int index) {
                  return getGoodsItem(showFreight: showFreight);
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

  Widget getGoodsItem({bool showFreight = true}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      child: IntrinsicHeight(
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(3)),
              child: Image.network(
                "http://n.sinaimg.cn/sinacn20190510s/87/w1080h607/20190510/0017-hwsffzc3790152.jpg",
                width: 65,
                height: 65,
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
                        data: "我是山沟名称",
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
                  data: "已满18周岁-件",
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
                        data: "1280.00",
                        style: TextStyle(
                            fontSize: 14, color: DSColors.color_FF6300),
                      ),
                    ),
                    if (showFreight)
                      DSText(
                        data: "运费:包邮",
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
              _orderTackController.useDiscount =
                  !_orderTackController.useDiscount;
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
                    DSText(
                      data: "无可用预充值抵扣",
                      style: TextStyle(color: DSColors.black9, fontSize: 12),
                    ),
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
                Expanded(
                    child: Row(
                  children: [
                    DSText(
                      data: "需支付",
                      style: TextStyle(color: DSColors.black3, fontSize: 14),
                    ),
                    DSText(
                      data: "￥" + "366.50",
                      style:
                          TextStyle(fontSize: 15, color: DSColors.primaryColor),
                    ),
                  ],
                )),
                Expanded(child: Container()),
                Expanded(
                  child: DSTouchable(
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        color: DSColors.primaryColor,
                        borderRadius:
                            const BorderRadius.all(Radius.circular(20)),
                      ),
                      child: Center(
                        child: DSText(
                          data: "立即支付",
                          style: TextStyle(color: DSColors.white, fontSize: 16),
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
}
