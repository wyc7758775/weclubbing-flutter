import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_batch_pay.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/order_details.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/order_list_item.dart';
import 'package:com_weclubbing_vicpalm/routes/order/services/service.dart';
import 'package:flutter/material.dart';
import 'package:keframe/frame_separate_widget.dart';
import 'package:keframe/size_cache_widget.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/list/list.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

///
class OrderListAll extends StatefulWidget {
  ///
  const OrderListAll({Key? key}) : super(key: key);

  @override
  _OrderListAllState createState() => _OrderListAllState();
}

class _OrderListAllState extends State<OrderListAll>
    with AutomaticKeepAliveClientMixin, OrderService {
  ///
  final allGoodsListController = DSListController<OrderInfoEntity>();

  /// 获取订单列表数据
  Future<DSListRequestNetworkResult<OrderInfoEntity>> getOrderList(
      int index) async {
    try {
      String statuses = '[1, 2, 3, 4, 5]';
      String? status;
      String? statusCode;

      final result =
          await getAllOrderList("$index", '', statuses, status, statusCode);

      return DSListRequestNetworkResult<OrderInfoEntity>(data: result);
    } catch (error, stackTrace) {
      Logger().debug(
        'getOrderList',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return DSListRequestNetworkResult<OrderInfoEntity>(
      noMore: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return SizeCacheWidget(
        child: DSList<OrderInfoEntity>.list(
      listController: allGoodsListController,
      padding: EdgeInsets.symmetric(
        horizontal: DSCommonStyles.spacingSm,
        vertical: DSCommonStyles.spacingSm,
      ),
      requestNetworkData: (int index) async => getOrderList(index),
      itemBuilder: (item, index) => FrameSeparateWidget(
          index: index,
          child: DSTouchable(
            onPress: () {
              Get.toNamed<dynamic>(OrderPageKeys.orderDetail, arguments: {
                'code': item.code,
                'callback': allGoodsListController
              });
            },
            child:
                OrderItem(order: item, listController: allGoodsListController),
          )),
    ));
  }

  @override
  bool get wantKeepAlive => true;
}
