import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/order/bindings/order_list_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/interface.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/search/search.dart';

import '../detail/order_details.dart';
import 'order_list_item.dart';

export 'package:com_weclubbing_vicpalm/routes/order/bindings/order_list_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';

/// 订单搜索路由参数
class OrderSearchProps {
  /// 构造器
  OrderSearchProps({required this.orderBelongTo});

  /// 你猜啊
  final OrderBelongToType orderBelongTo;
}

@GetXRouteGetPage(
    name: OrderPageKeys.orderSearchList, binding: OrderListBinding)

/// 订单搜索
class OrderSearch extends StatefulWidget {
  ///
  const OrderSearch({Key? key}) : super(key: key);

  @override
  _OrderSearchState createState() => _OrderSearchState();
}

class _OrderSearchState extends State<OrderSearch> {
  final _orderController = Get.find<OrderController>();
  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleSpacing: 0,
        title: _buildSearch(context),
        action: [_buildActive()],
        body: _buildList(context));
  }

  final _props = Get.arguments as OrderSearchProps;

  ///
  @override
  // ignore: must_call_super
  void dispose() {
    super.dispose();
    _orderController.keyword = '';
  }

  /// search bar
  Widget _buildSearch(BuildContext? context) {
    return DSSearch(
      textAlign: TextAlign.center,
      placeholder: "搜索订单",
      showIcon: true,
      onChange: (String text) {
        _orderController.keyword = text;
      },
    );
  }

  /// top action
  Widget _buildActive() {
    return DSTouchable(
        onPress: () {
          _orderController.getSearchListByKeywork();
        },
        child: const DSText(
          data: '搜索',
        ));
  }

  /// list
  Widget _buildList(BuildContext context) {
    return DSList<OrderInfoEntity>.list(
        listController: _orderController.searchListController,
        padding: EdgeInsets.symmetric(
          horizontal: DSCommonStyles.spacingSm,
          vertical: DSCommonStyles.spacingSm,
        ),
        requestNetworkData: (int index) async => _orderController.getList(
            index, _props.orderBelongTo, OrderStatusType.all),
        firstRefresh: true,
        frameRenderingPlaceholderBuilder: _placeholderBuilder,
        itemBuilder: _itemBuilder);
  }

  Widget _placeholderBuilder(OrderInfoEntity item, int index) {
    return const SizedBox();
  }

  Widget _itemBuilder(OrderInfoEntity item, int index) {
    return DSTouchable(
      onPress: () {
        Get.toNamed<dynamic>(OrderPageKeys.orderDetail,
            arguments: OrderDetailProps(
                code: item.code.toString(),
                listController: _orderController.searchListController,
                orderBelongType: _props.orderBelongTo));
      },
      child: OrderItem(
          order: item,
          listController: _orderController.searchListController,
          orderBelongTo: _props.orderBelongTo),
    );
  }
}
