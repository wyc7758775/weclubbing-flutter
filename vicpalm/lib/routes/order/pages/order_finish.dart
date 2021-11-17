import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/order/bindings/order_list_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/interface.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/detail/order_details.dart';
import 'package:flutter/cupertino.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/list/list.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

import 'list/order_list_item.dart';

export 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/order/bindings/order_list_binding.dart';

/// 完成订单
class OrderFinisProps {
  ///
  OrderFinisProps({required this.orderBelongTo});

  ///
  final OrderBelongToType orderBelongTo;
}

@GetXRouteGetPage(name: OrderPageKeys.orderFinish, binding: OrderListBinding)

///
class OrderFinish extends GetView<dynamic> {
  ///
  OrderFinish({Key? key}) : super(key: key);

  ///
  final _orderController = Get.find<OrderController>();

  ///
  final OrderFinisProps _props = Get.arguments as OrderFinisProps;

  ///
  final finishOrderListController = DSListController<OrderInfoEntity>();
  @override
  Widget build(BuildContext context) {
    return PageWidget(titleLabel: '完成订单', body: _list());
  }

  Widget _list() {
    return DSList<OrderInfoEntity>.list(
      listController: finishOrderListController,
      padding: EdgeInsets.symmetric(
        horizontal: DSCommonStyles.spacingSm,
        vertical: DSCommonStyles.spacingSm,
      ),
      frameRendering: true,
      requestNetworkData: (int index) async => _orderController.getList(
          index, OrderBelongToType.business, OrderStatusType.finish),
      frameRenderingPlaceholderBuilder: _placeholderBuilder,
      itemBuilder: _itemBuilder,
    );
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
                orderBelongType: _props.orderBelongTo,
                listController: finishOrderListController));
      },
      child: OrderItem(
          order: item,
          listController: finishOrderListController,
          orderBelongTo: _props.orderBelongTo),
    );
  }
}
