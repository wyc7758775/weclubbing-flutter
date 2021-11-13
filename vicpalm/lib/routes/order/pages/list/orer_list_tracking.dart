import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/interface.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/detail/order_details.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/list/order_list_item.dart';
import 'package:com_weclubbing_vicpalm/routes/order/services/service.dart';
import 'package:flutter/material.dart';
import 'package:keframe/frame_separate_widget.dart';
import 'package:keframe/size_cache_widget.dart';
import 'package:weclubbing_design/widgets/list/list.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

/// 订单列表 - 待发货
class OrderListTracking extends StatefulWidget {
  ///
  OrderListTracking({Key? key, this.orderBelongToType = OrderBelongToType.user})
      : super(key: key);

  ///
  OrderBelongToType orderBelongToType;
  @override
  _OrderListTrackingState createState() => _OrderListTrackingState();
}

class _OrderListTrackingState extends State<OrderListTracking>
    with AutomaticKeepAliveClientMixin, OrderService {
  ///
  final trackingGoodsListController = DSListController<OrderInfoEntity>();

  ///
  final _orderController = Get.find<OrderController>();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return SizeCacheWidget(
        child: DSList<OrderInfoEntity>.list(
            listController: trackingGoodsListController,
            padding: EdgeInsets.symmetric(
              horizontal: DSCommonStyles.spacingSm,
              vertical: DSCommonStyles.spacingSm,
            ),
            frameRendering: true,
            frameRenderingPlaceholderBuilder: _placeholderBuilder,
            requestNetworkData: (int index) async => _orderController.getList(
                index, OrderBelongToType.business, OrderStatusType.tracking),
            itemBuilder: _itemBuilder));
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
                listController: trackingGoodsListController));
      },
      child: OrderItem(
          order: item,
          listController: trackingGoodsListController,
          orderBelongTo: widget.orderBelongToType),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
