import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/interface.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/detail/order_details.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/list/order_list_item.dart';
import 'package:com_weclubbing_vicpalm/routes/order/services/service.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/list/list.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

/// 订单列表 - 待收货
// ignore: must_be_immutable
class OrderListReceiving extends StatefulWidget {
  ///
  OrderListReceiving(
      {Key? key, this.orderBelongToType = OrderBelongToType.user})
      : super(key: key);

  ///
  OrderBelongToType orderBelongToType;
  @override
  _OrderListReceivingState createState() => _OrderListReceivingState();
}

class _OrderListReceivingState extends State<OrderListReceiving>
    with AutomaticKeepAliveClientMixin, OrderService {
  ///
  final receivingGoodsListController = DSListController<OrderInfoEntity>();

  ///
  final _orderController = Get.find<OrderController>();

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return DSList<OrderInfoEntity>.list(
      listController: receivingGoodsListController,
      padding: EdgeInsets.symmetric(
        horizontal: DSCommonStyles.spacingSm,
        vertical: DSCommonStyles.spacingSm,
      ),
      requestNetworkData: (int index) async => _orderController.getList(
          index, OrderBelongToType.business, OrderStatusType.receiving),
      firstRefresh: true,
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
                orderBelongType: widget.orderBelongToType,
                listController: receivingGoodsListController));
      },
      child: OrderItem(
          order: item,
          listController: receivingGoodsListController,
          orderBelongTo: widget.orderBelongToType),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
