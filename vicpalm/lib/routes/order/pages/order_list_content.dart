import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/order_details.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/order_list_item.dart';
import 'package:flutter/material.dart';
import 'package:keframe/frame_separate_widget.dart';
import 'package:keframe/size_cache_widget.dart';
import 'package:weclubbing_design/widgets/list/list.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

/// 订单列表
// ignore: must_be_immutable
class OrderListContent extends StatefulWidget {
  ///
  OrderListContent({Key? key, required this.tagIndex}) : super(key: key);

  /// 当前tagIndex
  int tagIndex;

  @override
  _OrderListContentState createState() => _OrderListContentState();
}

class _OrderListContentState extends State<OrderListContent>
    with AutomaticKeepAliveClientMixin {
  final _orderController = Get.find<OrderController>();

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return SizeCacheWidget(
        child: DSList<OrderInfoEntity>.list(
      padding: EdgeInsets.symmetric(
        horizontal: DSCommonStyles.spacingSm,
        vertical: DSCommonStyles.spacingSm,
      ),
      requestNetworkData: (int index) async =>
          _orderController.getOrderList(index, widget.tagIndex),
      itemBuilder: (item, index) => FrameSeparateWidget(
          index: index,
          child: DSTouchable(
            onPress: () {
              Get.toNamed<dynamic>(OrderPageKeys.orderDetail,
                  parameters: {'code': item.code});
            },
            child: OrderItem(order: item),
          )),
    ));
  }

  @override
  bool get wantKeepAlive => true;
}
