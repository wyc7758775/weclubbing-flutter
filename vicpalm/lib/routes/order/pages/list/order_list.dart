import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/order/bindings/order_list_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/interface.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/list/order_search.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/order_finish.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/search/search.dart';
import 'package:weclubbing_design/widgets/search/search_theme.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

import 'order_list_after.dart';
import 'order_list_all.dart';
import 'order_list_pay.dart';
import 'order_list_receiving.dart';
import 'order_list_service.dart';
import 'orer_list_tracking.dart';

export 'package:com_weclubbing_vicpalm/routes/order/bindings/order_list_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

@GetXRouteGetPage(
  name: OrderPageKeys.orderList,
  binding: OrderListBinding,
  middlewares: [MustSignIn],
)

/// 订单列表框架
// &index: 默认tab索引值; &orderType: 当前要查看的列表-user 用户订单 business 商家订单
class OrderList extends StatefulWidget {
  ///
  const OrderList({Key? key}) : super(key: key);

  @override
  _OrderListState createState() => _OrderListState();
}

class _OrderListState extends State<OrderList>
    with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  late TabController _tabController;
  List<String> titles = ["全部", "待支付", "待核销", "待发货", "待收货"];
  final _orderController = Get.find<OrderController>();

  List<Widget> orderList = [];

  OrderBelongToType orderType = OrderBelongToType.user;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    orderType = Get.arguments['orderType'] as OrderBelongToType;

    if (orderType == OrderBelongToType.business) {
      titles = ['待支付', '待核销', '待发货', '待收货', '售后'];
    }

    _orderController.orderPages = _getOrderList();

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
    super.build(context);
    return PageWidget(
      titleLabel: "我的订单",
      action: [_buildActions()],
      body: Column(
        children: [_buildSearch(), _getTabs(), _getContent()],
      ),
    );
  }

  Widget _buildActions() {
    if (orderType == OrderBelongToType.business) {
      return DSTouchable(
          onPress: () {
            Get.toNamed<dynamic>(OrderPageKeys.orderFinish,
                arguments: OrderFinisProps(
                    orderBelongTo:
                        Get.arguments['orderType'] as OrderBelongToType));
          },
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
          Get.toNamed<dynamic>(OrderPageKeys.orderSearchList,
              arguments: OrderSearchProps(
                  orderBelongTo:
                      Get.arguments['orderType'] as OrderBelongToType));
        },
        child: DSSearchTheme(
            data: DSSearchThemeData(padding: 12),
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
          labelColor: Get.context!.color_primary,
          indicatorSize: TabBarIndicatorSize.label,
          controller: _tabController,
          tabs: titles.asMap().keys.map((index) {
            return Tab(
              text: titles[index],
            );
          }).toList()),
    );
  }

  /// 获取当前列表类型
  List<Widget> _getOrderList() {
    final List<Widget> userList = [
      OrderListAll(),
      OrderListPay(),
      OrderListService(),
      OrderListTracking(),
      OrderListReceiving(),
    ];

    final List<Widget> businessList = [
      OrderListPay(
        orderBelongToType: OrderBelongToType.business,
      ), // 待支付
      OrderListService(
        orderBelongToType: OrderBelongToType.business,
      ), // 带核销
      OrderListTracking(
        orderBelongToType: OrderBelongToType.business,
      ), // 待发货
      OrderListReceiving(
        orderBelongToType: OrderBelongToType.business,
      ), // 待收货
      OrderListAfter(
        orderBelongToType: OrderBelongToType.business,
      ), // 售后
    ];

    List<Widget> tempList = [];
    final OrderBelongToType orderType =
        Get.arguments['orderType'] as OrderBelongToType;
    if (orderType == OrderBelongToType.user) {
      tempList = userList;
    } else if (orderType == OrderBelongToType.business) {
      tempList = businessList;
    }
    return tempList;
  }

  /// 订单list
  Widget _getContent() {
    return Expanded(
      child: TabBarView(
        controller: _tabController,
        children: _orderController.orderPages,
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
