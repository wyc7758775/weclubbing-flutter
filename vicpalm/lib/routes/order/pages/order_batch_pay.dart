import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/order/bindings/order_list_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_batch_pay_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/widges/price_row.dart';
import 'package:com_weclubbing_vicpalm/routes/order/widges/product_item.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/pages/third_party_pay_popups.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/order/bindings/order_list_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';

@GetXRouteGetPage(name: OrderPageKeys.orderBatchPay, binding: OrderListBinding)

/// todo: 有bug
/// 合并订单支付
class OrderBatchPay extends GetView<dynamic> {
  ///
  OrderBatchPay({Key? key}) : super(key: key);

  /// 合并订单模块
  final _orderPayController = Get.find<OrderBatchPayController>();

  @override
  Widget build(BuildContext context) {
    return PageWidget(titleLabel: '订单支付', body: _buildContainer(context));
  }

  ///
  Widget _buildContainer(BuildContext context) {
    return Stack(
      children: [
        CustomScrollView(
          slivers: [
            SliverList(
              delegate: SliverChildListDelegate([
                _buildPrice(),
                _buildProducts(),
                const DSDivider(),
                _buildPriceMessage(),
                _buildPayMethod(),
                const SizedBox(height: 100),
              ]),
            )
          ],
        ),
        _buildAffirmPay(context)
      ],
    );
  }

  /// 正在支付 ¥4.00
  Widget _buildPrice() {
    final String totalPrice = Util.getPriceInFen2yuan(
        _orderPayController.orderAwaitPayPrice.toString());
    return Container(
      padding: EdgeInsets.symmetric(vertical: DSCommonStyles.spcingLg),
      child: Column(
        children: [
          const Text('正在支付'),
          SizedBox(height: DSCommonStyles.spacingXs),
          Text(
            '¥$totalPrice',
            style: TextStyle(fontSize: DSCommonStyles.fontSizePrice),
          ),
        ],
      ),
    );
  }

  /// 商品列表
  Widget _buildProducts() {
    final _currentOrders = _orderPayController.orders;
    final List<Widget> currentOrders = [];
    for (int i = 0; i < _currentOrders.length; i++) {
      currentOrders
          .add(_buildProduce(_currentOrders[i], i, _currentOrders.length));
    }

    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: DSCommonStyles.spacingSm,
          vertical: DSCommonStyles.spacingXs),
      child: Column(
        children: currentOrders,
      ),
    );
  }

  Widget _buildProduce(OrderInfoEntity orderItems, int index, int maxLength) {
    return Column(
      children: [
        OrderProductItem(orderInstance: orderItems),
        SizedBox(
          height: Get.context!.wbSize.s12,
        )
      ],
    );
  }

  /// 商品总价 - 运费(快递) - 优惠券折扣
  Widget _buildPriceMessage() {
    final String totalPrice = Util.getPriceInFen2yuan(
        _orderPayController.orderAwaitPayPrice.toString());
    final String carriage = Get.find<OrderController>().getCarriagePrice();
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: DSCommonStyles.spacingSm,
          vertical: DSCommonStyles.spacingXs),
      child: Column(
        children: [
          PriceRow(name: '商品总价', value: '¥$totalPrice', isShowUnit: true),
          SizedBox(
            height: DSCommonStyles.spacingXs,
          ),
          PriceRow(
            name: '运费（快递）',
            value: carriage,
            isShowUnit: true,
          )
        ],
      ),
    );
  }

  /// 支付方式
  Widget _buildPayMethod() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: DSCommonStyles.spacingXs),
      child: const ThirdPartyPayPopups(),
    );
  }

  /// 确认支付
  Widget _buildAffirmPay(BuildContext context) {
    final double safeBottom = MediaQuery.of(context).padding.bottom;
    return Positioned(
      bottom: 0,
      left: 0,
      child: Container(
        width: MediaQuery.of(context).size.width,
        padding: EdgeInsets.fromLTRB(16, 0, 16, safeBottom),
        child: DSButton(
            size: DSButtonSize.large,
            text: '确认支付',
            type: DSButtonType.primary,
            mainAxisSize: MainAxisSize.max,
            onPress: () {
              _orderPayController.pay();
            }),
      ),
    );
  }
}
