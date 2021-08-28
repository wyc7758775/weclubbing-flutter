import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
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
  final _orderController = Get.put(OrderController());

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return SizeCacheWidget(
        child: DSList<OrderInfoEntity>.list(
      // listController: _goodsManageController.shelfGoodsListController,
      padding: EdgeInsets.symmetric(
          horizontal: DSCommonStyles.spacingSm,
          vertical: DSCommonStyles.spacingSm),
      frameRendering: false,
      cacheable: false,
      requestNetworkData: (int index) =>
          _orderController.getOrderList(index, widget.tagIndex),
      itemBuilder: (item, index) => FrameSeparateWidget(
        index: index,
        placeHolder: Container(
          decoration: BoxDecoration(
              color: DSColors.lightBlue50,
              borderRadius: BorderRadius.circular(16)),
          height: 226,
        ),
        child: DSTouchable(
          onPress: () {
            Get.to<dynamic>(OrderDetails());
          },
          child: OrderItem(order: item!),
        ),
      ),
    ));
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
}
