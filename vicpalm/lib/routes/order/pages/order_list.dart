import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/order/bindings/order_list_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/search/search.dart';
import 'package:weclubbing_design/widgets/search/search_theme.dart';

@GetXRouteGetPage(name: OrderPageKeys.orderList, binding: OrderListBinding)

/// 订单列表
class OrderList extends StatefulWidget {
  ///
  const OrderList({Key? key}) : super(key: key);

  @override
  _OrderListState createState() => _OrderListState();
}

class _OrderListState extends State<OrderList>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<String> titles = ["全部", "待支付", "待核销", "待发货", "待收货"];

  final _orderController = Get.find<OrderController>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _tabController = TabController(length: titles.length, vsync: this);

    _tabController.addListener(() {
      if (_orderController.tabIndex != _tabController.index) {
        _orderController.tabIndex = _tabController.index;
        _orderController.getAllList();
      }
    });

    getData();
  }

  Future<void> getData() async {
    _orderController.getAllList();
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "我的订单",
      appBarColor: DSColors.white,
      leadingColor: DSColors.black,
      titleStyle: TextStyle(color: DSColors.black),
      action: [
        DSTouchable(
          onPress: () {
            // DSOverlay.showWidget()
          },
          child: Icon(
            Icons.more_horiz_sharp,
            size: 25,
            color: DSColors.black,
          ),
        )
      ],
      body: SafeArea(
        child: Column(
          children: [
            DSSearchTheme(
                data: DSSearchThemeData(padding: 20),
                child: DSSearch(
                  textAlign: TextAlign.center,
                  placeholder: "搜索订单",
                  showIcon: true,
                )),
            getTab(),
            Expanded(child: getContent())
          ],
        ),
      ),
    );
  }

  Widget getTab() {
    return Container(
      color: DSColors.white,
      child: TabBar(
          unselectedLabelColor: DSColors.black,
          labelColor: DSColors.primaryColor,
          indicatorSize: TabBarIndicatorSize.label,
          controller: _tabController,
          tabs: titles.asMap().keys.map((index) {
            return Tab(
              text: titles[index],
            );
          }).toList()),
    );
  }

  Widget getContent() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: TabBarView(
        controller: _tabController,
        children: [
          getOrderList(),
          getOrderList(),
          getOrderList(),
          getOrderList(),
          getOrderList(),
        ],
      ),
    );
  }

  Widget getOrderList() {
    return RefreshIndicator(
      onRefresh: _onRefresh,
      child: Obx(
        () => ListView.builder(
          itemCount: _orderController.orderList.length,
          itemBuilder: (BuildContext context, int index) {
            final OrderInfoEntity entity = _orderController.orderList[index];
            return DSTouchable(
                onPress: () {
                  // Get.to<dynamic>(OrderDetails());
                  _orderController
                      .finish(_orderController.orderList[index].code);
                },
                child: OrderItem(order: entity));
          },
        ),
      ),
    );
  }

  Future<void> _onRefresh() async {
    await Future.delayed(const Duration(seconds: 2), () {
      return true;
    });
  }
}

/// 订单项
class OrderItem extends StatelessWidget {
  ///
  const OrderItem({Key? key, required this.order}) : super(key: key);

  ///
  final OrderInfoEntity order;

  @override
  Widget build(BuildContext context) {
    final OrderInfoItems items = order.items[0];

    final Map _goodsImages = json.decode(
      items.productFileUrls[0].toString(),
    ) as Map;
    final List images = _goodsImages["illustration"] as List;

    final String companyImage = order.onshelfStore.bgUrls[0];
    final String companyName = order.onshelfStore.name;
    final String goodsImage = images[0].toString();
    final String goodsName = items.productName;
    final String goodsSku = items.skuName;
    final String num = items.num.toString();
    final String price = (items.price / 100).toDouble().toString();
    final String subtotal = (items.totalPrice / 100).toDouble().toString();
    final String total = (order.totalPrice / 100).toDouble().toString();
    final String count = order.count.toString();
    final String carriage = order.carriage == 0
        ? "包邮"
        : (order.carriage / 100).toDouble().toString();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        color: DSColors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 50,
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.circular(6)),
                  child: Image.network(
                    companyImage,
                    width: 20,
                    height: 20,
                    fit: BoxFit.cover,
                  ),
                ),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: DSText(
                      data: companyName,
                      style: TextStyle(fontSize: 15, color: DSColors.black),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                DSText(
                  data: "订单已完成",
                  style: TextStyle(color: DSColors.black9, fontSize: 14),
                ),
              ],
            ),
          ),
          IntrinsicHeight(
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.circular(8)),
                  child: Image.network(
                    goodsImage,
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
                Expanded(
                    child: Container(
                  margin: const EdgeInsets.only(left: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                  child: DSText(
                                data: goodsName,
                                style: TextStyle(
                                    fontSize: 14, color: DSColors.black3),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              )),
                              const SizedBox(
                                width: 40,
                              ),
                              DSText(
                                data: "￥$price",
                                style: TextStyle(
                                    fontSize: 14, color: DSColors.black3),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              DSText(
                                data: goodsSku,
                                style: TextStyle(
                                    fontSize: 14, color: DSColors.black9),
                              ),
                              DSText(
                                data: "X$num",
                                style: TextStyle(
                                    fontSize: 14, color: DSColors.black9),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Wrap(
                        spacing: 10,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 2, horizontal: 4),
                            decoration: BoxDecoration(
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(5)),
                              color: DSColors.primaryColor.withOpacity(0.2),
                            ),
                            child: DSText(
                              data: "物流商品",
                              style: TextStyle(
                                  fontSize: 12, color: DSColors.primaryColor),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 2, horizontal: 4),
                            decoration: BoxDecoration(
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(5)),
                              color: DSColors.primaryColor.withOpacity(0.2),
                            ),
                            child: DSText(
                              data: "全民赚佣",
                              style: TextStyle(
                                  fontSize: 12, color: DSColors.primaryColor),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ))
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12.5),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: DSColors.color_E5)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                DSText(
                  data: "共$count件",
                  style: TextStyle(fontSize: 14, color: DSColors.black9),
                ),
                const SizedBox(
                  width: 10,
                ),
                DSText(
                  data: "运费：$carriage",
                  style: TextStyle(fontSize: 14, color: DSColors.black9),
                ),
                const SizedBox(
                  width: 10,
                ),
                Row(
                  children: [
                    DSText(
                      data: "需付：",
                      style: TextStyle(fontSize: 14, color: DSColors.black9),
                    ),
                    DSText(
                      data: "￥$total",
                      style:
                          TextStyle(fontSize: 16, color: DSColors.color_FF6300),
                    )
                  ],
                )
              ],
            ),
          ),
          SizedBox(
            height: 50,
            child: Row(
              children: [
                Expanded(child: Container()),
                Expanded(
                    child: Row(
                  textDirection:
                      order.status == 3 ? TextDirection.ltr : TextDirection.rtl,
                  children: [
                    Expanded(
                        child: DSTouchable(
                      child: Container(
                        height: 30,
                        decoration: BoxDecoration(
                          border: Border.all(color: DSColors.primaryColor),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(15)),
                        ),
                        child: Center(
                          child: DSText(
                            data: "联系卖家",
                            style: TextStyle(
                                fontSize: 12, color: DSColors.primaryColor),
                          ),
                        ),
                      ),
                    )),
                    const SizedBox(
                      width: 16,
                    ),
                    Expanded(
                      child: order.status == 3
                          ? Container(
                              height: 30,
                              decoration: BoxDecoration(
                                border: Border.all(color: DSColors.black9),
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(15)),
                              ),
                              child: Center(
                                child: DSText(
                                  data: "删除",
                                  style: TextStyle(
                                      fontSize: 12, color: DSColors.black9),
                                ),
                              ),
                            )
                          : Container(),
                    ),
                  ],
                )),
              ],
            ),
          )
        ],
      ),
    );
  }
}
