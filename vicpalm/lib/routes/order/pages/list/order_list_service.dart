import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/interface.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/detail/order_details.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/list/order_list_item.dart';
import 'package:com_weclubbing_vicpalm/routes/order/services/order_make_service.dart';
import 'package:flutter/material.dart';
import 'package:keframe/frame_separate_widget.dart';
import 'package:keframe/size_cache_widget.dart';
import 'package:weclubbing_design/widgets/list/list.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

/// 订单列表 - 带核销
// ignore: must_be_immutable
class OrderListService extends StatefulWidget {
  ///
  OrderListService({Key? key, this.orderBelongToType = OrderBelongToType.user})
      : super(key: key);

  ///
  OrderBelongToType orderBelongToType;

  @override
  _OrderListServiceState createState() => _OrderListServiceState();
}

class _OrderListServiceState extends State<OrderListService>
    with AutomaticKeepAliveClientMixin, OrderMakeService {
  ///
  final serviceGoodsListController = DSListController<OrderInfoEntity>();

  /// 获取订单列表数据
  Future<DSListRequestNetworkResult<T>> getLists<T>(int index) async {
    List<T>? result;
    try {
      if (widget.orderBelongToType == OrderBelongToType.user) {
        String statuses = '[1, 2, 3, 4, 5]';
        String status = '2';
        String statusCode = 'waiting';
        result =
            await getAllOrderList("$index", '', statuses, status, statusCode)
                as List<T>;
      } else if (widget.orderBelongToType == OrderBelongToType.business) {
        result = await getOrderListByMerchant(
            pageIndex: index.toString(),
            // startTime: '',
            // endTime: '',
            status: '2',
            statusCode: 'waiting') as List<T>;
      }
      // return DSListRequestNetworkResult<T>(data: result);
    } catch (error, stackTrace) {
      Logger().debug(
        'getOrderList',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return DSListRequestNetworkResult<T>(
        data: result, noMore: result == null || result.isEmpty);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return DSList<OrderInfoEntity>.list(
      listController: serviceGoodsListController,
      padding: EdgeInsets.symmetric(
        horizontal: DSCommonStyles.spacingSm,
        vertical: DSCommonStyles.spacingSm,
      ),
      frameRendering: true,
      requestNetworkData: (int index) async => getLists<OrderInfoEntity>(index),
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
                listController: serviceGoodsListController));
      },
      child: OrderItem(
          order: item,
          listController: serviceGoodsListController,
          orderBelongTo: widget.orderBelongToType),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
