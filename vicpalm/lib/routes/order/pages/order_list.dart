import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/order/bindings/order_list_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/order_details.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/search/search.dart';
import 'package:weclubbing_design/widgets/search/search_theme.dart';

import 'order_list_item.dart';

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
    _orderController.tabIndex = Get.arguments as int;
    _tabController.index = _orderController.tabIndex;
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
      action: [_buildActions()],
      body: SafeArea(
        child: Column(
          children: [_buildSearch(), _getTabs(), _getContent()],
        ),
      ),
    );
  }

  Widget _buildActions() {
    return DSTouchable(
      onPress: () {
        // DSOverlay.showWidget()
      },
      child: Icon(
        Icons.more_horiz_sharp,
        size: 25,
        color: DSColors.black,
      ),
    );
  }

  Widget _buildSearch() {
    return DSSearchTheme(
        data: DSSearchThemeData(padding: 20),
        child: DSSearch(
          textAlign: TextAlign.center,
          placeholder: "搜索订单",
          showIcon: true,
        ));
  }

  /// 订单tags
  Widget _getTabs() {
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

  /// 订单list
  Widget _getContent() {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: TabBarView(
          controller: _tabController,
          children: [
            _getOrderList(),
            _getOrderList(),
            _getOrderList(),
            _getOrderList(),
            _getOrderList(),
          ],
        ),
      ),
    );
  }

  Widget _getOrderList() {
    return RefreshIndicator(
      onRefresh: _onRefresh,
      child: Obx(
        () => ListView.builder(
          itemCount: _orderController.orderList.length,
          itemBuilder: (BuildContext context, int index) {
            final OrderInfoEntity entity = _orderController.orderList[index];
            return DSTouchable(
                onPress: () {
                  Get.to<dynamic>(OrderDetails());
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
