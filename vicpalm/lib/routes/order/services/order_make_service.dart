import 'dart:convert';
import 'dart:core';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/shopping_cart_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/api_constants.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/cart_logistics_temple_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/customer_order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/logistics_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_action_after_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_cancel_coomplain_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_delete_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_get_tracking_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_profit_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_reply_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/shopping_cart_submit_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/repositories/repositories.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

/// 数据层服务 - 订单操作
/// ??? 啥玩意儿？怎么这里也有一个数据层的，好几个地方了
/// todo: 待整合这么多一摸一样的数据层
mixin OrderMakeService {
  ///网络请求
  final _orderRepository = OrderRepository();

  ///用户控制器
  final _userController = UserController();

  ///获取优惠券
  //operate 操作类型首次从购物车调起结算页传0；在结算页操作优惠券重新计算传1，默认0
  //ShoppingCartEntity
  // provinceCode省份code

  //可能要去掉处理无法配送的商品
  Future<List<ShoppingCartSubmitResponseEntity>> getCoupon(
      String operate,
      List<ShoppingCartEntity> shoppingCartList,
      String provinceCode,
      Map<String, ShoppingCartSubmitResponseEntity> couponCodes,
      Map<String, CartLogisticsTempleEntity> temples) async {
    List<ShoppingCartSubmitResponseEntity> res = [];
    //拼接参数  param 入参示例：
    // [{storeCode:xxxxxxx,carts:[{cartId:xx,couponIds:[xx,xx]}],couponCodes:[xxxx,xxxx]},
    // {storeCode:xxxxxxx,carts:[{cartId:xx,couponIds:[xx,xx]}],couponCodes:[xxxx,xxxx]}]

    List<Map<String, dynamic>> a = [];
    for (final element in shoppingCartList) {
      final map = <String, dynamic>{};
      final carts = <String, dynamic>{};

      int count = 0;
      for (final item in element.items) {
        ///支持配送才传到服务器
        if (item.productTypeCode == "logistics") {
          final productCode = item.productCode;
          if (productCode != null) {
            if (temples[item.productCode] != null) {
              final delivery = temples[productCode]!.delivery ?? false;
              if (delivery == true) {
                count++;
                carts['cartId'] = item.id;
                carts['couponIds'] = item.coupons;
              }
            }
          }
        } else {
          carts['cartId'] = item.id;
          carts['couponIds'] = item.coupons;
          count++;
        }
      }

      ///有商品了才上传
      if (count > 0) {
        map['storeCode'] = element.storeCode;
        map['carts'] = <dynamic>[];
        map['carts'].add(carts);

        ///把对应的选择也传上去
        map['couponCodes'] =
            couponCodes[element.storeCode]?.currentUseVipCouponCodes ?? [];
        a.add(map);
      }
    }
    final jsonStringA = json.encode(a);
    if (_userController.userInfo.code != null) {
      final _result = await _orderRepository.getCartCoupon(
          _userController.userInfo.code!, operate, jsonStringA, provinceCode);
      if (_result.result) {
        return _result.data!;
      }
    }
    return res;
  }

  /// 1、获取物流地址
  Future<List<CartLogisticsTempleEntity>> getLogisticsTemple(
    List<String> productCodes,
    String provinceCode,
  ) async {
    List<CartLogisticsTempleEntity> res = [];
    final Map<String, dynamic> params = <String, dynamic>{};
    params["productCodes"] = json.encode(productCodes);
    params["provinceCode"] = provinceCode;
    try {
      final _result =
          await ApiClient().getResult<List<CartLogisticsTempleEntity>>(
        path: OrderApi.logisticsTemples,
        query: params,
      );
      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getLogisticsTemple',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return res;
  }

  /// 2、获取商家订单
  // @keyword:关键字 ,
  // @startTime/@endTime: 开始/结束时间;YYYY-MM-DD HH:mm:ss
  // @storeCode: 代理商的code，使用权限管理传过来的code
  // @statuses: 订单状态合集JSON.stringify([1, 2, 3, 4, 5])
  // @status: 传单个的订单状态情况使用这个
  // @statusCode: 'tracking' / 'waiting' / 'receiving' 待发货/待核销/待收货
  Future<List<OrderInfoEntity>?> getOrderListByMerchant(
      {required String pageIndex,
      String keyword = '',
      String? startTime,
      String? endTime,
      String? storeCode,
      String? statuses,
      String? status,
      String? statusCode}) async {
    final Map<String, dynamic> params = <String, dynamic>{
      'pageIndex': pageIndex,
      'pageLimit': '20',
      'typeCodes ':
          json.encode(['logistics', 'service', 'virtual', 'deposit', 'estate']),
      'keyword': keyword,
      'startTime': startTime,
      'endTime': endTime,
      'storeCode': storeCode,
      'statuses': statuses,
      'status': status,
      'statusCode': statusCode
    };
    try {
      final _result = await ApiClient().getResult<OrderListResponseEntity>(
        path: OrderApi.orderListByMerchant,
        query: params,
      );
      if (_result.data!.xList.isNotEmpty) {
        return _result.data!.xList;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getLogisticsTemple',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return [];
  }

  /// 获取所有订单列表 - 旧版
  Future<List<OrderInfoEntity>> getAllOrderList(String page, String keyword,
      [String? statuses,
      String? status,
      String? statusCode,
      int? mergeOrder]) async {
    late ApiClientResult<OrderListResponseEntity> _result;
    try {
      _result = await _orderRepository.getOrderList(
          page, '10', statuses, status, statusCode, keyword, mergeOrder);
    } catch (e) {
      Logger().error(e);
    }
    if (_result.data!.xList.isNotEmpty) {
      return _result.data!.xList;
    } else {
      return [];
    }
  }

  /// 删除订单
  /// * 参数
  /// * [orderCode] 类型: [String], 必填, 文件Id，从协议列表接口中获取
  Future<OrderDeleteEntity?> deleteOrder(String orderCode) async {
    try {
      final result = await ApiClient().postResult<OrderDeleteEntity>(
          path: OrderApiKeys.deleteOrder,
          query: <String, String>{
            "orderCode": orderCode,
          });

      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug(
        'deleteOrder',
        error: e,
      );
    }
  }

  /**
   * 取消订单
   * @orderCodes * 多个订单以逗号相隔
   * */
  ///
  Future<OrderDeleteEntity?> cancelOrder(String orderCodes) async {
    try {
      final result = await ApiClient().postResult<OrderDeleteEntity>(
          path: OrderApiKeys.cancel,
          query: <String, String>{
            "orderCodes": orderCodes,
          });

      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug(
        'deleteOrder',
        error: e,
      );
    }
  }

  /// 获取订单详情 211115144451
  Future<OrderInfoEntity> getOrderInfoByCode(String code) async {
    late OrderInfoEntity orderInfoEntity;
    try {
      final _result = await _orderRepository.getOrderInfo(code);
      orderInfoEntity = _result.data!;
    } catch (e) {
      Logger().error(e);
    }
    return orderInfoEntity;
  }

  /// 客户订完完成
  Future<void> finishOrder(String orderCodes) async {
    try {
      final _result = await _orderRepository.finish(orderCodes);
      Logger().error(_result.message);
    } catch (e) {
      Logger().error(e);
    }
  }

  /// 查询物流search
  Future<LogisticsEntity> getLogisticsInformation(String num) async {
    late LogisticsEntity logisticsEntity;
    try {
      final _result = await _orderRepository.search(num);
      if (_result.result) {
        logisticsEntity = _result.data!;
      } else {
        logisticsEntity = LogisticsEntity();
      }
    } catch (e) {
      Logger().debug(e);
    }
    return logisticsEntity;
  }

  /// 收益的交易详情获取订单数据
  Future<OrderInfoProfitEntity> getOrderDetailsByProfitService(
      {required String relationCode}) async {
    try {
      final result = await ApiClient().getResult<OrderInfoProfitEntity>(
          path: OrderApi.orderDetailsForProfit,
          query: <String, String>{"code": relationCode},
          showLoading: true);

      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug(e);
    }

    return OrderInfoProfitEntity();
  }

  /// 收益获取订单信息
  Future<CustomerOrderInfoEntity> getCustomerOrderInfoService(
      {required String orderCode}) async {
    try {
      final result = await ApiClient().getResult<CustomerOrderInfoEntity>(
        path: OrderApi.customerOrderInfo,
        query: <String, String>{"orderCode": orderCode},
      );

      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug(e);
    }

    return CustomerOrderInfoEntity();
  }

  /// 查询物流单号是否正常
  Future<OrderGetTrackingEntity?> getHasTrack({required String num}) async {
    try {
      final result = await ApiClient().getResult<OrderGetTrackingEntity>(
          path: OrderApi.hasTrack,
          query: <String, String>{"num": num},
          showLoading: true);

      if (result.data != null) {
        return result.data;
      }
    } catch (e) {
      Logger().debug(e);
    }
  }

  /// 物流单号和订单进行绑定 - 发货
  Future<OrderGetTrackingEntity?> submitTrackNumber(
      {required String orderCodes, required String trackingNumber}) async {
    try {
      final result = await ApiClient().getResult<OrderGetTrackingEntity>(
          path: OrderApi.submitTrackNumber,
          query: <String, String>{
            "orderCodes": orderCodes,
            'trackingNumber': trackingNumber
          },
          showLoading: true);

      if (result.data != null) {
        return result.data;
      }
    } catch (e) {
      Logger().debug(e);
    }
  }

  /// 签收 🐶
  Future<OrderDeleteEntity?> signOrder({required String orderCode}) async {
    try {
      final result = await ApiClient().postResult<OrderDeleteEntity>(
          path: OrderApi.signOrder,
          query: <String, String>{
            "orderCode": orderCode,
          },
          showLoading: true);

      if (result.data != null) {
        return result.data;
      }
    } catch (e) {
      Logger().debug(e);
    }
  }

  /// 核销
  /// @orderCodes：核销码 @mergeOrder:不懂是啥，是否是合并订单？0 否 1 是?
  Future<OrderGetTrackingEntity?> checkQrOrder(
      {required String orderCodes}) async {
    try {
      final result = await ApiClient().postResult<OrderGetTrackingEntity>(
          path: OrderApi.finishService,
          query: <String, String>{"orderCodes": orderCodes},
          showLoading: true);

      if (result.data != null) {
        return result.data;
      }
    } catch (e) {
      Logger().debug(e);
    }
  }

  /// 投诉订单
  /// @orderCode: 订单号
  /// @typeCode: 投诉类型，return_order/refund_order 申请退货退款/申请仅退款
  /// @title：选择的理由
  /// @description: 描述
  /// @url
  Future<OrderActionAfterEntity?> complainOrder(
      {required String orderCode,
      required String typeCode,
      required String title,
      String? description,
      String? url}) async {
    try {
      final result = await ApiClient().postResult<OrderActionAfterEntity>(
          path: OrderApi.complainOrder,
          query: <String, String>{
            "orderCode": orderCode,
            "typeCode": typeCode,
            "title": title,
            "description": description ?? '',
            "url": url ?? ''
          },
          showLoading: true);

      if (result.data != null) {
        return result.data;
      }
    } catch (e) {
      Logger().debug(e);
    }
  }

  /// /customerorder/cancelComplain
  /// 用户取消售后申请
  Future<OrderCancelCoomplainEntity?> cancelComplainOrder(
      {required String afterSaleCode}) async {
    try {
      final result = await ApiClient().postResult<OrderCancelCoomplainEntity>(
          path: OrderApi.cancelComplainOrder,
          query: <String, String>{'afterSaleCode': afterSaleCode},
          showLoading: true);

      if (result.data != null) {
        return result.data;
      }
    } catch (e) {
      Logger().debug(e);
    }
  }

  /// 同意/拒绝 售后
  Future<OrderReplyEntity?> afterSaleReplyOrder(
      {required String afterSaleCode,
      required String typeCode,
      String? url,
      dynamic content}) async {
    try {
      String? contentJson = json.encode(content);
      final result = await ApiClient().postResult<OrderReplyEntity>(
          path: OrderApi.afterSaleReply,
          query: <String, String>{
            'afterSaleCode': afterSaleCode,
            'typeCode': typeCode, //'store_agree',
            'userCode': _userController.userInfo.code.toString(),
            'content': contentJson,
            'url': url ?? '[]'
          },
          showLoading: true);

      if (result.data != null) {
        return result.data;
      }
    } catch (e) {
      Logger().debug(e);
    }
  }

  /// 商家输入串码
  Future<OrderGetTrackingEntity?> submitTrackingNumber({
    required String orderCode,
    required String trackingNumber,
  }) async {
    try {
      final result = await ApiClient().postResult<OrderGetTrackingEntity>(
          path: OrderApi.submitTrackingNumber,
          query: <String, String>{
            'orderCode': orderCode,
            'trackingNumber': trackingNumber, //'store_agree',
          },
          showLoading: true);

      if (result.data != null) {
        return result.data;
      }
    } catch (e) {
      Logger().debug(e);
    }
  }
}
