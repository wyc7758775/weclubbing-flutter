import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/interface.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_batch_pay_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_status_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/order_action.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/order_agent.dart';
import 'package:com_weclubbing_vicpalm/routes/order/widges/product_item.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/radio/radio.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 订单列表Item
class OrderItem extends StatelessWidget {
  /// orderItem 控制器
  final _orderItemController = Get.put(OrderItemController());

  ///用户控制器
  final _userController = UserController();

  /// 合并订单模块
  final _orderPayController = Get.find<OrderBatchPayController>();

  ///
  OrderItem(
      {Key? key,
      required this.order,
      required this.listController,
      this.isShowRadio,
      this.orderBelongTo})
      : super(key: key);

  /// 订单Item的参数
  final OrderInfoEntity order;

  /// 当前订单类别
  final OrderBelongToType? orderBelongTo;

  /// 订单列表的控制器
  final DSListController<OrderInfoEntity> listController;

  /// 是否显示下面待支付栏 - 只有待支付列表出现
  final bool? isShowRadio;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        color: DSColors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildMerchantInfo(context),
          _buildGoodsInfo(),
          _buildFinalPrice(context),
          _buildAddress(context),
          _buildAgentInfo(),
          _buildOptions()
        ],
      ),
    );
  }

  /// 头部企业信息和订单已完成情况
  Widget _buildMerchantInfo(BuildContext context) {
    if (order.items!.isEmpty) {
      return const SizedBox();
    }
    String companyImage = order.onshelfStore?.bgUrls![0] ?? '';
    String companyName = order.onshelfStore?.name ?? '数据异常';
    final OrderInfoItems orderItems = order.items![0];

    if (orderBelongTo == OrderBelongToType.business) {
      companyImage = order.user?.headimg ?? '';
      companyName = order.user?.nickname ?? '数据异常';
    }
    final String orderStatusText = _orderItemController
        .getOrderStatusText(
            status: order.status ?? 0,
            afterSaleStatus: order.items?.first.afterSale?.status ?? 0,
            afterSale: order.items?.first.afterSale,
            addressType: order.addressType ?? '',
            endPayTime: order.endPayTime,
            isSigned: order.isSigned,
            dueTime: order.dueTime,
            onshelfStoreCode: order.onshelfStoreCode,
            merchantCode: _userController.userInfo.merchantCode,
            storeCode: order.storeCode,
            trackingNumberExist: order.trackingNumberExist,
            typeCode: orderItems.typeCode ?? '',
            orderType: orderBelongTo as OrderBelongToType)['tagText']
        .toString();

    return SizedBox(
        height: 50,
        child: DSTouchable(
          onPress: () {
            if (orderBelongTo == OrderBelongToType.business) return;
            Get.toNamed<dynamic>(CompanyPageKeys.companyDetailsPage,
                arguments: order.storeCode);
          },
          child: Row(
            children: [
              _buildRadio(),
              companyImage == ''
                  ? const SizedBox()
                  : ClipRRect(
                      borderRadius: const BorderRadius.all(Radius.circular(6)),
                      child: Image.network(
                        companyImage,
                        width: 20,
                        height: 20,
                        fit: BoxFit.cover,
                      ),
                    ),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: DSText(
                    data: companyName,
                    style: Get.context!.t13,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              DSText(
                data: orderStatusText,
                style: Get.context!.t13.color_primary(context),
              ),
            ],
          ),
        ));
  }

  /// 待支付的选择按钮
  Widget _buildRadio() {
    if (isShowRadio == null || !isShowRadio!) {
      return const SizedBox();
    }
    return SizedBox(
      width: 50,
      height: 50,
      child: DSRadio(
        mainAxisSize: MainAxisSize.min,
        onChanged: (checked) {
          _orderPayController.handleChangeOrder(order);
        },
      ),
    );
  }

  /// 订单商品信息
  Widget _buildGoodsInfo() {
    return OrderProductItem(orderInstance: order);
  }

  /// 价格 件数 总结
  Widget _buildFinalPrice(BuildContext context) {
    final String total = Util.getPriceInFen2yuan(order.totalPrice.toString());
    final String count = order.count.toString();
    final String carriage = order.carriage == 0
        ? "包邮"
        : (order.carriage ?? 1 / 100).toDouble().toString();
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: Border(
            bottom: BorderSide(width: 0.5, color: Get.context!.color_f1f2f5)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          DSText(
            data: "共$count件",
            style: Get.context!.t12.fw500.color_858c96(context),
          ),
          const SizedBox(
            width: 10,
          ),
          DSText(
            data: "运费:$carriage",
            style: Get.context!.t12.fw500.color_858c96(context),
          ),
          SizedBox(
            width: Get.context!.wbSize.s8,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              DSText(
                data: "需付:",
                style: Get.context!.t13.fw500.color_27292b(context),
              ),
              Text(
                '￥',
                style: Get.context!.t12.fw500.color_27292b(context),
              ),
              DSText(
                data: total,
                style: Get.context!.t18.fw500.color_27292b(context),
              )
            ],
          )
        ],
      ),
    );
  }

  /// 核销地址
  Widget _buildAddress(BuildContext context) {
    if (order.addressType != 'merchant') {
      return const SizedBox();
    }
    final String companyName = order.onshelfStore?.name ?? '';
    final String address = order.address ?? '';
    final String lat = order.lat.toString();
    final String lng = order.lng.toString();
    return Container(
      padding: EdgeInsets.only(top: context.wbSize.s12),
      child: DSTouchable(
        onPress: () {
          Get.toNamed<dynamic>(CompanyPageKeys.merchantNavigation, parameters: {
            "name": companyName,
            "lat": lat,
            "lng": lng,
            "address": address
          });
        },
        child: Row(
          verticalDirection: VerticalDirection.up,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Icon(
              Icons.location_on_outlined,
              color: DSColors.primaryColor,
              size: 20,
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('核销地址', style: Get.context!.t14.color_27292b(context)),
                const SizedBox(
                  height: 4,
                ),
                SizedBox(
                  width: 250,
                  child: Text(
                    address,
                    overflow: TextOverflow.ellipsis,
                    softWrap: false,
                    style: Get.context!.t13,
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }

  /// 代理 - 代销
  Widget _buildAgentInfo() {
    return OrderAgent(
        order: order, orderBelongTo: orderBelongTo ?? OrderBelongToType.user);
  }

  /// 底部主要功能按钮button
  Widget _buildOptions() {
    return OrderAction(
        order: order,
        listController: listController,
        orderBelongTo: orderBelongTo ?? OrderBelongToType.user);
  }
}
