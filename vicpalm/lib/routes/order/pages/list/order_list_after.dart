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
import 'package:weclubbing_design/widgets/datetime_picker/datetime_picker.dart';
import 'package:weclubbing_design/widgets/list/list.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

/// 订单列表 - 售后
class OrderListAfter extends StatefulWidget {
  ///
  OrderListAfter({Key? key, this.orderBelongToType = OrderBelongToType.user})
      : super(key: key);

  ///
  OrderBelongToType orderBelongToType;

  @override
  _OrderListTrackingState createState() => _OrderListTrackingState();
}

class _OrderListTrackingState extends State<OrderListAfter>
    with AutomaticKeepAliveClientMixin, OrderService {
  ///
  final trackingGoodsListController = DSListController<OrderInfoEntity>();

  ///
  final _orderController = Get.find<OrderController>();

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return _buildList();
  }

  /// 订单列表
  Widget _buildList() {
    return DSList<OrderInfoEntity>.list(
      listController: trackingGoodsListController,
      padding: EdgeInsets.symmetric(
        horizontal: DSCommonStyles.spacingSm,
        vertical: DSCommonStyles.spacingSm,
      ),
      frameRendering: true,
      requestNetworkData: _requestNetworkData,
      header: _header(),
      frameRenderingPlaceholderBuilder: _placeholderBuilder,
      itemBuilder: _itemBuilder,
    );
  }

  Future<DSListRequestNetworkResult<OrderInfoEntity>> _requestNetworkData(
      int index) async {
    return _orderController.getList(
        index, OrderBelongToType.business, OrderStatusType.after);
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

  Widget _header() {
    return DSTouchable(
        onPress: () {
          DSDatetimePicker.show(onConfirm: (value) {});
        },
        child: Container(
          width: 343,
          height: 30,
          color: Colors.red,
          child: const Text('当前UI实在不好看'),
        ));
  }

  @override
  bool get wantKeepAlive => true;
}
