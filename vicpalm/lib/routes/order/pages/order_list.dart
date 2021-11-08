import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/order/bindings/order_list_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/search/search.dart';
import 'package:weclubbing_design/widgets/search/search_theme.dart';

import 'order_list_all.dart';
import 'order_list_pay.dart';
import 'order_list_receiving.dart';
import 'order_list_service.dart';
import 'orer_list_tracking.dart';

export 'package:com_weclubbing_vicpalm/routes/order/bindings/order_list_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';

@GetXRouteGetPage(name: OrderPageKeys.orderList, binding: OrderListBinding)

/// 订单列表框架
// &index: 默认tab索引值; &orderType: 当前要查看的列表-user 用户订单 business 商家订单
class OrderList extends StatefulWidget {
  ///
  const OrderList({Key? key}) : super(key: key);

  @override
  _OrderListState createState() => _OrderListState();
}

class _OrderListState extends State<OrderList>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<String> titles = ["全部", "待支付", "待核销", "待发货", "待收货"];
  final _orderController = Get.find<OrderController>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    if (Get.arguments['orderType'] == 'business') {
      titles = ['待支付', '待发货', '待核销', '待收货', '售后'];
    }

    _tabController = TabController(length: titles.length, vsync: this);
    _orderController.tabIndex = Get.arguments['index'] as int;
    _tabController.index = _orderController.tabIndex;
    _tabController.addListener(() {
      if (_orderController.tabIndex != _tabController.index) {
        _orderController.tabIndex = _tabController.index;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "我的订单",
      action: [_buildActions()],
      body: Column(
        children: [_buildSearch(), _getTabs(), _getContent()],
      ),
    );
  }

  Widget _buildActions() {
    if (Get.arguments['orderType'] == 'business') {
      return DSTouchable(
          child: Text('已完成订单',
              style: TextStyle(
                  color: DSColors.black,
                  fontSize: DSCommonStyles.fontSizePrimary)));
    }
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
    return DSTouchable(
        onPress: () {
          Get.toNamed<dynamic>(OrderPageKeys.orderSearchList);
        },
        child: DSSearchTheme(
            data: DSSearchThemeData(padding: 20),
            child: DSSearch(
                textAlign: TextAlign.center,
                placeholder: "搜索订单",
                showIcon: true,
                enable: false)));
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
    /// tabs
    const Map<String, List> tabs = {
      'user': <Widget>[
        OrderListAll(),
        OrderListPay(),
        OrderListService(),
        OrderListTracking(),
        OrderListReceiving(),
      ],
      'business': <Widget>[
        OrderListPay(), // 待支付
        OrderListService(), // 带核销
        OrderListTracking(), // 待发货
        OrderListReceiving(), // 待收货
        OrderListReceiving(), // 售后
      ]
    };
    return Expanded(
      child: TabBarView(
        controller: _tabController,
        children: tabs[Get.arguments['orderType'].toString()] as List<Widget>,
      ),
    );
  }
}
