import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/interface.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_batch_pay_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_detail_after_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_status_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 展示这里模块的入口路由
enum OrderActionRouteKeys {
  /// 订单列表
  orderList,

  /// 订单详情
  orderDetail
}

/// 订单action
class OrderAction extends StatelessWidget {
  /// 订单数据
  final OrderInfoEntity order;

  /// 当前列表控制器
  final DSListController<OrderInfoEntity> listController;

  /// 当前列表所属
  final OrderBelongToType orderBelongTo;

  /// 构造器
  OrderAction(
      {Key? key,
      required this.order,
      required this.listController,
      required this.orderBelongTo,
      this.isShowAfterAfter,
      this.routerKey = OrderActionRouteKeys.orderList})
      : super(key: key);

  /// orderItem 控制器
  final _orderItemController = Get.put(OrderItemController());

  ///用户控制器
  final _userController = UserController();

  /// 订单控制器
  final _orderController = Get.put(OrderController());

  /// 合并订单模块
  final _orderPayController = Get.find<OrderBatchPayController>();

  /// 订单详情 售后控制器
  /// todo:这个是一个功能的业务组件，在这里调用的话，会拿不到订单的数据
  // final _orderDetailAfter = Get.find<OrderDetailAfterController>();

  ///
  final bool? isShowAfterAfter;

  ///
  final OrderActionRouteKeys? routerKey;

  /// 当前按钮
  List<Widget>? _options;

  /// 获取当前的操作
  List<Widget> getOptions<T>() {
    _orderController.currentListController = listController;
    final String couponCode = _orderController.getCouponCodes(order);
    final Map<OrderButtonInUser, Widget> userButtons = {
      OrderButtonInUser.emptyView: const SizedBox(
        width: 80,
      ),
      OrderButtonInUser.imUser: DSButton(
          onPress: () =>
              {_orderController.routeChat(order, OrderImTargetType.agent)},
          type: DSButtonType.primary,
          size: DSButtonSize.medium,
          text: '联系卖家'),
      OrderButtonInUser.imMerchant: DSButton(
        size: DSButtonSize.medium,
        text: '联系商家',
        onPress: () =>
            {_orderController.routeChat(order, OrderImTargetType.agent)},
      ),
      OrderButtonInUser.delete: DSButton(
          onPress: () async {
            DSDialog.show(
                titleText: '提示',
                messageText: '是否删除该订单',
                onConfirm: () async {
                  final loadingFn = DSToast.show(type: DSToastType.loading);
                  try {
                    await _orderController.delete(order);
                  } catch (error, stackTrace) {
                    Logger().debug(
                      'deleteOrder',
                      error: error,
                      stackTrace: stackTrace,
                    );
                  } finally {
                    listController.refresh();
                    await loadingFn();
                  }
                });
            // await Future<void>.delayed(const Duration(seconds: 1));
          },
          size: DSButtonSize.medium,
          text: '删除'),
      OrderButtonInUser.pay: DSButton(
          onPress: () {
            _orderPayController.initData(); // 有可能之前已经有多选了
            _orderPayController.handleChangeOrder(order);
            Get.toNamed<void>(OrderPageKeys.orderBatchPay)?.then((_) {
              _orderPayController.initData();
              listController.refresh(); // 不刷新当前的页面的话，那个订单前面的选择没有办法清楚
            });
          },
          type: DSButtonType.primary,
          size: DSButtonSize.medium,
          text: '立即支付'),
      OrderButtonInUser.cancel: DSButton(
          onPress: () {
            DSDialog.show(
                titleText: '提示',
                messageText: '是否取消该订单',
                onConfirm: () async {
                  final loadingFn = DSToast.show(type: DSToastType.loading);
                  try {
                    await _orderController.cancel(order);
                  } catch (error, stackTrace) {
                    Logger().debug(
                      'deleteOrder',
                      error: error,
                      stackTrace: stackTrace,
                    );
                  } finally {
                    listController.refresh();
                    await loadingFn();
                  }
                });
          },
          size: DSButtonSize.medium,
          text: '取消订单'),
      OrderButtonInUser.showQr: DSButton(
          onPress: () {
            _orderController.qrShow(couponCode);
          },
          type: DSButtonType.primary,
          size: DSButtonSize.medium,
          text: '出示券码'),
      OrderButtonInUser.affirmReceipt: DSButton(
          onPress: () async {
            // todo: 写在这里有点多余
            DSDialog.show(
                titleText: '确认收货',
                messageText: '确认收货后将会自动完成订单',
                onConfirm: () async {
                  final loadingFn = DSToast.show(type: DSToastType.loading);
                  try {
                    await _orderController.receipt(order);
                  } catch (error, stackTrace) {
                    Logger().debug(
                      'deleteOrder',
                      error: error,
                      stackTrace: stackTrace,
                    );
                  } finally {
                    listController.refresh();
                    await loadingFn();
                  }
                });
          },
          type: DSButtonType.primary,
          size: DSButtonSize.medium,
          text: '确认收货'),
      OrderButtonInUser.evidence: DSButton(
          onPress: () => {
                Get.toNamed<dynamic>(OrderPageKeys.orderConsignment,
                    arguments: {
                      'key': OrderConsignmentPageType.afterConsignment,
                      'orderInfo': order
                    })
              },
          type: DSButtonType.primary,
          size: DSButtonSize.medium,
          text: '上传凭证'),
      OrderButtonInUser.updateEvidence: DSButton(
          onPress: () => {
                Get.toNamed<dynamic>(OrderPageKeys.orderConsignment,
                    arguments: {
                      'key': OrderConsignmentPageType.afterConsignment,
                      'orderInfo': order
                    })
              },
          type: DSButtonType.primary,
          size: DSButtonSize.medium,
          text: '修改物流单号'),
      OrderButtonInUser.damage: Row(
        children: [
          const Text(
            '退款将被扣除违约金',
            textAlign: TextAlign.right,
            style: TextStyle(color: Colors.red),
          ),
          SizedBox(width: Get.context!.wbSize.s8),
          DSButton(
              onPress: () =>
                  {_orderController.routeChat(order, OrderImTargetType.agent)},
              type: DSButtonType.primary,
              size: DSButtonSize.medium,
              text: '联系卖家')
        ],
      ),
      OrderButtonInUser.payment: const Expanded(
        child: Text(
          '该定金商品不可退款',
          textAlign: TextAlign.right,
          style: TextStyle(color: Colors.red),
        ),
      ),
    };
    final Map<OrderButtonInMerchant, Widget> merchantButtons = {
      OrderButtonInMerchant.emptyView: const SizedBox(width: 80),
      OrderButtonInMerchant.pay: const SizedBox(),
      OrderButtonInMerchant.checkQr: DSButton(
          onPress: () {
            Get.toNamed<dynamic>(OrderPageKeys.orderConsignment, arguments: {
              'key': OrderConsignmentPageType.checkQr,
              'orderInfo': order,
              'listController': listController
            });
          },
          type: DSButtonType.primary,
          size: DSButtonSize.medium,
          text: '扫码核销'),
      OrderButtonInMerchant.signIn: DSButton(
          onPress: () {
            _orderController.signOrderHandle(order, listController);
          },
          size: DSButtonSize.medium,
          type: DSButtonType.primary,
          text: '签收'),
      OrderButtonInMerchant.consignment: DSButton(
          onPress: () {
            Get.toNamed<dynamic>(OrderPageKeys.orderConsignment, arguments: {
              'key': OrderConsignmentPageType.consignment,
              'orderInfo': order
            });
          },
          size: DSButtonSize.medium,
          type: DSButtonType.primary,
          text: '发货'),
      OrderButtonInMerchant.inputCode: DSButton(
          onPress: () {
            _orderController.inputCode(order);
          },
          size: DSButtonSize.medium,
          type: DSButtonType.primary,
          text: '输入串码'),
      OrderButtonInMerchant.delete:
          DSButton(onPress: () {}, size: DSButtonSize.medium, text: '删除'),
      OrderButtonInMerchant.upAfter: DSButton(
          onPress: () {
            _orderController.qrShow(couponCode);
          },
          size: DSButtonSize.medium,
          text: '上传售后凭证'),
      OrderButtonInMerchant.agreeAfter: DSButton(
          onPress: () {
            _orderController.agreeAfter(order);
          },
          size: DSButtonSize.medium,
          type: DSButtonType.primary,
          text: '同意'),
      OrderButtonInMerchant.rejectAfter: DSButton(
          onPress: () {
            _orderController.rejectAfter(order);
          },
          size: DSButtonSize.medium,
          text: '拒绝'),
      OrderButtonInMerchant.confirmGet: DSButton(
          onPress: () {
            _orderController.confirmGetAfterGoods(order);
          },
          size: DSButtonSize.medium,
          type: DSButtonType.primary,
          text: '确认收到退货'),
      OrderButtonInMerchant.imUser: DSButton(
          onPress: () {
            _orderController.routeChat(order, OrderImTargetType.user);
          },
          size: DSButtonSize.medium,
          text: '联系买家'),
      OrderButtonInMerchant.imAgent: DSButton(
          onPress: () {
            _orderController.routeChat(order, OrderImTargetType.agent);
          },
          size: DSButtonSize.medium,
          text: '联系代理'),
      OrderButtonInMerchant.imStore: DSButton(
          onPress: () {
            _orderController.routeChat(order, OrderImTargetType.store);
          },
          size: DSButtonSize.medium,
          text: '联系厂家'),
    };
    final OrderInfoItems orderItems = order.items![0];

    List<T> target = _orderItemController.getUserButtons<T>(orderBelongTo,
        status: order.status ?? 0,
        typeCode: orderItems.typeCode ?? '',
        addressType: order.addressType ?? '',
        isSigned: order.isSigned ?? 0,
        trackingNumberExist: order.trackingNumberExist!,
        returnAble: orderItems.returnAble ?? 0,
        damagePrice: orderItems.damagePrice ?? 0,
        onshelfStoreCode: order.onshelfStoreCode ?? '',
        storeCode: order.storeCode ?? '',
        merchantCode: _userController.userInfo.merchantCode ??
            order.storeCode ??
            '', // 暂时用这个code,应该是要用代理权限那个界面传过来的code
        afterSale: orderItems.afterSale,
        isShowAfterAfter:
            isShowAfterAfter != null ? isShowAfterAfter as bool : false);
    List<Widget> tempList = []; // 占位符
    if (orderBelongTo == OrderBelongToType.user) {
      userButtons.forEach((key, value) {
        if (target.contains(key)) {
          tempList.add(_packContainer(value));
        }
      });
    } else if (orderBelongTo == OrderBelongToType.business) {
      merchantButtons.forEach((key, value) {
        if (target.contains(key)) {
          tempList.add(_packContainer(value));
        }
      });
    }

    return tempList;
  }

  @override
  Widget build(BuildContext context) {
    if (orderBelongTo == OrderBelongToType.user) {
      _options = getOptions<OrderButtonInUser>();
    } else {
      _options = getOptions<OrderButtonInMerchant>();
    }
    if (_options == null) {
      return const SizedBox();
    } else {
      return Container(
        padding: EdgeInsets.only(
            top: context.wbSize.s16, bottom: context.wbSize.s12),
        child: Row(
          children: [
            _buildDeadline(),
            Expanded(
                child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.end,
              children: _options as List<Widget>,
            )),
          ],
        ),
      );
    }
  }

  /// 截止时间
  /// todo: 静默更新失效
  Widget _buildDeadline() {
    if (order.status != 1 || (routerKey == OrderActionRouteKeys.orderDetail)) {
      return const SizedBox();
    }
    return Row(
      children: [
        Text(
          '截止时间: ',
          style: TextStyle(
              color: DSColors.black6, fontSize: DSCommonStyles.fontSizePrimary),
        ),
        DSCountdown(
          duration: Duration(milliseconds: order.endPayTime ?? 0),
          builder: (value) {
            String time = Util.getEndTimeText(order.endPayTime ?? 0,
                hasUnitType: DateUnitType.hours);
            if (time == '已结束') {
              listController.refresh();
            }
            return Text(
              time,
              style: TextStyle(color: DSColors.black6, fontSize: 14),
            );
          },
        )
      ],
    );
  }

  Widget _packContainer(Widget data) {
    return Container(
      padding: EdgeInsets.only(left: DSCommonStyles.spacingXs),
      child: data,
    );
  }
}
