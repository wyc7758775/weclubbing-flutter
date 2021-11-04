import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_buttons_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 订单item控制器
class OrderItemController extends GetxController {
  ///
  OrderItemController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
  }

  /// 0.1. 是否是代理商
  bool isAgentStore(
      {required String onshelfStoreCode, required String merchantCode}) {
    return onshelfStoreCode == merchantCode;
  }

  /// 0.2. 是否有代理商
  bool hasAgentStore(
      {required String onshelfStoreCode, required String storeCode}) {
    return onshelfStoreCode == storeCode;
  }

  /// 0.3. 是否渠道商
  bool isChannel({required String storeCode, required String merchantCode}) {
    return storeCode == merchantCode;
  }

  /** 
  *   到店核销的组合是： service 和 merchant   -> logistics 和 merchant
  *   物流商品的组合是： logistics 和 user
  */
  /// 0.4 是否是到店商品
  bool isShowService(String typeCode, String addressType) {
    return typeCode == 'service' ||
        (typeCode == 'logistics' && addressType == 'merchant');
  }

  /// 0.5 是否显示扫码核销
  bool hasCodeServie(
      String typeCode, String onshelStoreCode, String storeCode, int isSigned) {
    bool firstCase = typeCode == 'service' ||
        (typeCode == 'logistics' && onshelStoreCode == storeCode);
    bool secondCase = isSigned != 0;
    return firstCase || secondCase;
  }

  /// 0.6 是否显示确认收货
  bool hasTakeProduct(
      String typeCode, String addressType, bool trackingNumberExist) {
    return typeCode == 'logistics' &&
        addressType == 'user' &&
        trackingNumberExist;
  }

  /// 0.7 是否在备货中
  bool isAgentStockUp(OrderInfoEntity order) {
    bool isStockUp = false;

    if (order.items.isNotEmpty) {
      if (order.items[0].typeCode == 'logistics' &&
          order.addressType == 'merchant') {
        if (hasAgentStore(
                onshelfStoreCode: order.onshelfStoreCode ?? '',
                storeCode: order.storeCode) &&
            order.isSigned == 0) {
          isStockUp = true;
        }
      }
    }

    return isStockUp;
  }

  /**
   * 一、获取订单状态描述
   */
  /// @params{status: 订单状态, aftersaleStatus: 售后的状态, endPayTime: 订单截止时间, orderType：当前查看的是商家或者用户角度}
  Map<String, Object> getOrderStatusText(
      {int status = 0,
      String addressType = 'user',
      int? afterSaleStatus,
      double? endPayTime,
      int? dueTime,
      int? endTime,
      String orderType = 'customer',
      String? onshelfStoreCode,
      String? merchantCode,
      String? storeCode,
      bool? trackingNumberExist,
      dynamic? afterSale,
      int? isSigned,
      String typeCode = ''}) {
    final Map<int, String> statusMap = {
      0: 'status0',
      1: 'status1',
      2: 'status2',
      3: 'status3',
      4: 'status4',
      5: 'status5'
    };

    final Map<int, String> orderStatusMap = orderStatusStategise(
        afterSaleStatus, orderType, dueTime, endTime,
        addressType: addressType,
        onshelfStoreCode: onshelfStoreCode,
        merchantCode: merchantCode,
        storeCode: storeCode,
        trackingNumberExist: trackingNumberExist,
        afterSale: afterSale,
        isSigned: isSigned,
        typeCode: typeCode)[statusMap[status]]() as Map<int, String>;

    final tagText = orderStatusMap[0].toString();
    final replenishText = orderStatusMap[1].toString();

    return {'tagText': tagText, 'replenishText': replenishText};
  }

  /// 订单状态策略模式
  Map<String, dynamic> orderStatusStategise(
      int? afterSaleStatus, String? orderType, int? dueTime, int? endTime,
      {required String addressType,
      String? onshelfStoreCode,
      String? merchantCode,
      String? storeCode,
      bool? trackingNumberExist,
      dynamic? afterSale,
      int? isSigned,
      String typeCode = 'logistics'}) {
    return <String, dynamic>{
      'status0': () {
        return {0: '订单已取消', 1: '超出付款时间/已取消待付款订单'};
      },
      'status1': () {
        return {0: '待支付', 1: '超出付款时间/已取消待付款订单'};
      },
      'status2': () {
        return orderStatus2(
            orderType: orderType,
            dueTime: dueTime,
            endTime: endTime ?? 0,
            typeCode: typeCode,
            addressType: addressType,
            onshelfStoreCode: onshelfStoreCode ?? '',
            storeCode: storeCode ?? '',
            merchantCode: merchantCode ?? '',
            trackingNumberExist: trackingNumberExist ?? false,
            afterSale: afterSale,
            isSigned: isSigned);
      },
      'status3': () {
        return {0: '订单已完成', 1: '超出付款时间/已取消待付款订单'};
      },
      'status4': () {
        return {0: '订单已取消', 1: '超出付款时间/已取消待付款订单'};
      },
      'status5': () {
        final Map<int, String> orderAfterStatusMap = orderAdterStateus(
            afterSaleStatus, 'return_order',
            dueTime: dueTime);
        return {
          0: orderAfterStatusMap[0].toString(),
          1: orderAfterStatusMap[1].toString(),
        };
      },
    };
  }

  /// 订单售后判断 (get)
  Map<int, String> orderAdterStateus(int? afterSaleStatus, String? typeCode,
      {String orderType = 'customer',
      String addressType = 'user',
      int? dueTime}) {
    if (afterSaleStatus == null || typeCode == null) {
      return {0: '售后中', 1: ''};
    }

    final Map<String, String> saleTextMap = {
      'return_order': '退款',
      'refund_order': '仅退款',
    };

    //  当前退款的类型
    final String saleTexts = saleTextMap[typeCode].toString();

    final Map<int, dynamic> afterStatusMap = <int, dynamic>{
      1: <int, String>{
        0: orderType == 'customer' ? '售后申请中' : '买家申请$saleTexts',
        1: '等待商家处理'
      },
      2: <int, String>{0: '$saleTexts申请已通过', 1: '卖家受理通过'},
      3: <int, String>{0: '已拒绝$saleTexts', 1: '卖家受理拒绝'},
      4: <int, String>{0: '售后中', 1: '退换中'},
      5: <int, String>{0: '售后中', 1: '售后已完成'},
      6: <int, String>{0: '售后中', 1: '售后已取消'},
    };

    return {
      0: afterStatusMap[afterSaleStatus][0].toString(),
      1: afterStatusMap[afterSaleStatus][1].toString()
    };
  }

  /// 订单状态2
  Map<int, String> orderStatus2(
      {bool trackingNumberExist = false,
      String? orderType,
      int? dueTime,
      int? endTime,
      dynamic? afterSale = true,
      required String typeCode,
      required String addressType,
      required String onshelfStoreCode,
      required String storeCode,
      required String merchantCode,
      int? isSigned}) {
    // 0. 测试，以后删除
    afterSale = false;
    // 1.是否已发货 trackingNumberExist
    final bool isExpress = trackingNumberExist;
    // 2. 订单中 的售后情况
    // if (afterSale) {
    //   return {
    //     0: orderStatus2OfAfterSale()[0].toString(),
    //     1: orderStatus2OfAfterSale()[1].toString(),
    //   };
    // }
    // 3.有售后状态 && 售后被拒绝 status == 3 => 暂时划掉这层判断，似乎永远进不来
    final Map<String, dynamic> stategise = <String, dynamic>{
      'EntityProduct': orderStatus2OfEntityProduct,
      'VirtualProduct': orderStatus2OfVirtualProduct
    };

    final Map<int, String> orderStatus2Map =
        stategise[Util.getGoodsTypeText(typeCode)](
            addressType,
            typeCode,
            onshelfStoreCode,
            storeCode,
            merchantCode,
            dueTime,
            endTime,
            orderType,
            isExpress,
            isSigned) as Map<int, String>;

    return {
      0: orderStatus2Map[0].toString(),
      1: orderStatus2Map[1].toString(),
    };
  }

  /// 订单状态2 - 售后: 订单进心中的时候也可以进行退款操作
  Map<int, String> orderStatus2OfAfterSale() {
    return {
      0: '',
      1: '',
    };
  }

  /// 2. 订单状态2 - 实体商品类型
  Map<int, String> orderStatus2OfEntityProduct(
      [String? addressType,
      String? typeCode,
      String? onshelfStoreCode,
      String? storeCode,
      String? merchantCode,
      int? dueTime,
      int? endTime,
      String? orderType,
      bool? isExpress,
      int? isSigned]) {
    final Map<String, dynamic> stategise = <String, dynamic>{
      'merchant': orderStatus2OfEntityProductMerchant,
      'user': orderStatus2OfVirtualProductUser
    };

    final Map<int, String> orderStatus2OfEntityProductMap =
        stategise[addressType](
            onshelfStoreCode,
            storeCode,
            merchantCode,
            typeCode,
            orderType,
            dueTime,
            addressType,
            isExpress,
            isSigned) as Map<int, String>;

    return {
      0: orderStatus2OfEntityProductMap[0].toString(),
      1: orderStatus2OfEntityProductMap[1].toString()
    };
  }

  /// 订单状态2 - 实体商品类型 - 到店商品
  Map<int, String> orderStatus2OfEntityProductMerchant(
      [String? onshelfStoreCode,
      String? storeCode,
      String? merchantCode,
      String? typeCode = 'logistics',
      String? orderType,
      int? dueTime,
      String? addressType,
      bool? isExpress,
      int? isSigned]) {
    String tagText = '待核销';
    String replenishText = '';
    if (hasAgentStore(
        onshelfStoreCode: onshelfStoreCode ?? '', storeCode: storeCode ?? '')) {
      // 代理
      final bool needExpress =
          typeCode == 'logistics'; // logistics：到店-物流  logistics: 到店-到店

      final Map<String, dynamic> agentStatusText = <String, dynamic>{
        'merchant_logistics':
            orderStatus2OfEntityProductMerchantLogistice, // 到店-物流
        'merchant_service': orderStatus2OfEntityProductMerchantService, // 到店-到店
      };
      tagText = agentStatusText['merchant_$typeCode'](
              isExpress: isExpress,
              orderType: orderType ?? '',
              onshelfStoreCode: onshelfStoreCode,
              merchantCode: merchantCode,
              storeCode: storeCode,
              isSigned: isSigned,
              addressType: addressType)[0]
          .toString();
      replenishText = agentStatusText['merchant_$typeCode'](
              orderType: orderType ?? '',
              addressType: addressType ?? '',
              dueTime: dueTime ?? 0)[1]
          .toString();
    } else {
      // 自卖
      if (orderType == 'customer') {
        final String tempTime = Util.getEndTimeText(dueTime!);
        replenishText = '自动核销截止倒计时：$tempTime';
      } else if (orderType == 'merchant') {
        replenishText = '买家还未到店进行核销，请尽快联系买家到店进行核销！';
      }
    }
    return {0: tagText, 1: replenishText};
  }

  /// 订单状态2 - 实体商品类型 - 到店货源 被 代理商 发布成 物流商品
  Map<int, String> orderStatus2OfEntityProductMerchantLogistice(
      {required String orderType,
      required String addressType,
      bool isExpress = false,
      String merchantCode = '',
      String onshelfStoreCode = '',
      int isSigned = 1,
      int? dueTime,
      String? storeCode}) {
    String tagText = '待核销';
    String replenishText = '';

    final bool isGetChannel =
        isChannel(storeCode: storeCode ?? '', merchantCode: merchantCode);
    final bool isGetAgentStore = isAgentStore(
        merchantCode: merchantCode, onshelfStoreCode: onshelfStoreCode);

    if (!isExpress) {
      if (orderType == 'customer') {
        tagText = '备货中';
        replenishText = '您已成功支付，卖家正在备货中！';
      } else {
        if (!isGetChannel && isGetAgentStore) {
          tagText = '已付款成功';
          replenishText = '买家已付款成功，请提醒厂家发货！';
        } else {
          tagText = '已付款成功';
          replenishText = '买家已付款成功，请在规定的时间内发货！';
        }
      }
    } else {
      if (isSigned == 1) {
        tagText = '待核销';
        if (orderType == 'customer') {
          replenishText = "您还未到店进行核销，请尽快到店进行核销！";
        } else if (orderType == 'merchant') {
          if (!isGetChannel && isGetAgentStore) {
            replenishText = "买家还未到店进行核销，请尽快联系买家到店进行核销！";
          } else if (isGetChannel && !isGetAgentStore) {
            replenishText = "买家还未到店进行核销";
          }
        }
      } else {
        if (orderType == 'customer') {
          tagText = "备货中2";
          replenishText = "您已成功支付，卖家正在备货中";
        } else if (orderType == 'merchant') {
          if (!isGetChannel && isGetAgentStore) {
            tagText = "已发货";
            replenishText = "厂家已发货，请确定收货！";
          } else if (isGetChannel && !isGetAgentStore) {
            tagText = "未收货";
            replenishText = "您已发货，请联系代理确认收货！";
          }
        }
      }
    }

    return {0: tagText, 1: replenishText};
  }

  /// 订单状态2 - 实体商品类型 - 到店货源 被 代理商 发布成 到店商品
  Map<int, String> orderStatus2OfEntityProductMerchantService(
      {required String orderType,
      required String addressType,
      bool isExpress = false,
      String merchantCode = '',
      String onshelfStoreCode = '',
      int isSigned = 1,
      int? dueTime,
      String? storeCode}) {
    String replenishText = '';
    if (orderType == 'customer') {
      final String tempTime = Util.getEndTimeText(dueTime ?? 0);
      // final String tempTime = '1';
      replenishText = '自动核销截止倒计时：$tempTime';
    } else if (orderType == 'merchant') {
      replenishText = '买家还未到店进行核销，请尽快联系买家到店进行核销！';
    }

    return {0: '待核销', 1: replenishText};
  }

  /// 订单状态2 - 实体商品类型 - 物流商品
  Map<int, String> orderStatus2OfVirtualProductUser(
      [String? onshelfStoreCode,
      String? storeCode,
      String? merchantCode,
      String? typeCode = 'logistics',
      String? orderType,
      int? dueTime,
      String? addressType,
      bool? isExpress,
      int? isSigned]) {
    isExpress ??= false;
    String tagText = '';
    String replenishText = '';

    if (orderType == 'customer') {
      tagText = isExpress ? '卖家已发货' : '已付款成功';
      replenishText = isExpress ? '卖家已发货，请确定收货！' : '您已付款成功，商家正在抓紧备货发货中！';
    } else if (orderType == 'merchant') {
      final bool isGetChannel = isChannel(
          storeCode: storeCode ?? '', merchantCode: merchantCode ?? '');
      final bool isGetAgentStore = isAgentStore(
          merchantCode: merchantCode ?? '',
          onshelfStoreCode: onshelfStoreCode ?? '');

      // 自卖
      if (isGetChannel && isGetAgentStore) {
        tagText = isExpress ? "未收货" : '已付款成功';
        replenishText = isExpress ? "您已发货，请联系买家确认收货！" : '买家已付款成功，请在规定的时间内发货！';
      }
      // 渠道
      else if (isGetChannel && !isGetAgentStore) {
        tagText = isExpress ? "已发货" : '已付款成功';
        replenishText = isExpress ? "您已发货，请联系买家确认收货！" : '买家已付款成功，请在规定的时间内发货！';
      }
      // 代理
      else if (!isGetChannel && isGetAgentStore) {
        tagText = isExpress ? "已发货" : '已付款成功';
        replenishText = isExpress ? "厂家已发货，请提醒买家收货！" : '买家已付款成功，请提醒厂家发货！';
      }
    }

    return {0: tagText, 1: replenishText};
  }

  /// 3.订单状态2 虚拟商品类型
  Map<int, String> orderStatus2OfVirtualProduct(
      [String? addressType,
      String? typeCode,
      String? onshelfStoreCode,
      String? storeCode,
      String? merchantCode,
      int? dueTime,
      int? endTime,
      String? orderType,
      bool? isExpress,
      int? isSigned]) {
    final Map<String, dynamic> virtualOrderMap = <String, dynamic>{
      'deposit': virtualOfdeposit,
      'virtual': virtualOfShelf,
      'estate': {
        0: '待核销',
        1: '24小时自动核销',
      },
    };

    return {
      0: virtualOrderMap[typeCode](
              typeCode: typeCode,
              dueTime: dueTime,
              endTime: endTime,
              merchantCode: merchantCode)[0]
          .toString(),
      1: virtualOrderMap[typeCode](
              orderType: orderType,
              onshelfStoreCode: onshelfStoreCode,
              storeCode: storeCode,
              merchantCode: merchantCode)[1]
          .toString()
    };
  }

  /// 3.1 订单状态2 - 虚拟商品类型 - 定金
  Map<int, String> virtualOfdeposit({
    String? typeCode,
    int? dueTime,
    int? endTime,
    String? orderType,
    String? onshelfStoreCode,
    String? storeCode,
    String? merchantCode,
  }) {
    final String endTImeData = Util.getEndTimeText(dueTime ?? 0);

    return {0: '已付款成功', 1: endTImeData};
  }

  /// 3.2 订单状态2 - 虚拟商品类型 - 虚拟
  Map<int, String> virtualOfShelf({
    String? orderType,
    String? onshelfStoreCode,
    String? storeCode,
    String? merchantCode,
    String? typeCode,
    int? dueTime,
    int? endTime,
  }) {
    String replenishText = '';
    if (orderType == 'customer') {
      replenishText = '您已付款成功，商家正在备货发货中！';
    } else if (orderType == 'merchant') {
      final bool isGetChannel = isChannel(
          storeCode: storeCode ?? '', merchantCode: merchantCode ?? '');
      final bool isGetAgentStore = isAgentStore(
          merchantCode: merchantCode ?? '',
          onshelfStoreCode: onshelfStoreCode ?? '');

      if (isGetChannel && isGetAgentStore) {
        replenishText = '买家已付款成功，请提醒厂家发货或输入串码！';
      } else {
        replenishText = '买家已付款成功，请在规定的时间内发货或输入串码！';
      }
    }
    return {0: '已付款成功', 1: replenishText};
  }

  /**
   * 二、功能按键 
   * ! 吸取教训，上面使用的策略模式一塌糊涂，写得相当糟糕，还不如if else 清晰明了;
   * ! dart 在使用map的时候，预编译阶段就会判断所有的传参类型
   */

  ///
  OrderButtonsEntity conditionMap = OrderButtonsEntity();

  /// 用户的操作功能
  final Map<String, Widget> userButtons = {
    'emptyView': const DSText(data: ''),
    'imUser': const DSButton(
        type: DSButtonType.primary, size: DSButtonSize.medium, text: '联系卖家'),
    'imMerchant': const DSButton(size: DSButtonSize.medium, text: '联系商家'),
    'delete': DSButton(size: DSButtonSize.medium, text: '删除'),
    'pay': const DSButton(
        type: DSButtonType.primary, size: DSButtonSize.medium, text: '立即支付'),
    'cancel': const DSButton(size: DSButtonSize.medium, text: '取消订单'),
    'showQr': const DSButton(
        type: DSButtonType.primary, size: DSButtonSize.medium, text: '出示券码'),
    'affirmReceipt': DSButton(
        type: DSButtonType.primary, size: DSButtonSize.medium, text: '确认收货'),
    'evidence': const DSButton(
        type: DSButtonType.primary, size: DSButtonSize.medium, text: '上传凭证'),
    'damage': const DSText(data: '退款将被扣除违约金'),
    'payment': const Expanded(
      child: Text(
        '该定金商品不可退款',
        textAlign: TextAlign.right,
        style: TextStyle(color: Colors.red),
      ),
    ),
  };

  /// 用户默认的按钮
  List<String> target = ['imMerchant', 'delete']; // 目标数组

  /// 商家的操作按钮
  final Map<String, Widget> merchantButtons = {
    'imUser': const DSButton(size: DSButtonSize.medium, text: '联系卖家'),
    'imMerchant': const DSButton(size: DSButtonSize.medium, text: '删除'),
    'delete': const DSButton(size: DSButtonSize.medium, text: '删除'),
  };

  /// 根据条件返回用户订单的按钮
  List<String> getUserButtons(
      {required int status,
      required String typeCode,
      required String addressType,
      required int isSigned,
      required bool trackingNumberExist,
      required int returnAble,
      required int damagePrice,
      required String onshelfStoreCode,
      required String storeCode}) {
    conditionMap = OrderButtonsEntity(
        status,
        typeCode,
        addressType,
        isSigned,
        trackingNumberExist,
        returnAble,
        damagePrice,
        onshelfStoreCode,
        storeCode);

    if (status == 1) {
      target = userButtonsByStatus1();
    } else if (status == 2) {
      target = userButtonsByStatus2();
    } else if (status == 3 || status == 4) {
      target = userButtongByStatus3();
    } else if (status == 5) {
      target = userButtonByStatus5();
    }

    // List<Widget> tempList = []; // 占位符
    // userButtons.forEach((key, value) {
    //   if (target.contains(key)) {
    //     tempList.add(value);
    //   }
    // });
    return target;
  }

  /// status1: await pay
  List<String> userButtonsByStatus1() {
    return ['pay', 'cancel'];
  }

  /// status2: pay after ing
  List<String> userButtonsByStatus2() {
    String goodType = Util.getGoodsTypeText(conditionMap.typeCode); // 商品类型
    if (goodType == 'EntityProduct') {
      return userButtongsByStatus2InEntityProduct();
    } else if (goodType == 'VirtualProduct') {
      return userButtongsByStatus2InVirtualProduct();
    }
    return ['pay', 'imMerchant'];
  }

  /// status2: entityProduct
  List<String> userButtongsByStatus2InEntityProduct() {
    List<String> tempList = ['imMerchant'];
    if (isShowService(conditionMap.typeCode, conditionMap.addressType) &&
        hasCodeServie(conditionMap.typeCode, conditionMap.onshelfStoreCode,
            conditionMap.storeCode, conditionMap.isSigned)) {
      tempList.add('showQr');
    } else if (hasTakeProduct(conditionMap.typeCode, conditionMap.addressType,
        conditionMap.trackingNumberExist)) {
      tempList.add('affirmReceipt');
    }
    if (tempList.length < 2) {
      tempList.add('emptyView');
    }

    return tempList;
  }

  /// status2: virtualProduce
  List<String> userButtongsByStatus2InVirtualProduct() {
    List<String> tempList = [];
    userButtons['damage'] =
        DSText(data: '退款将被扣除违约金${conditionMap.damagePrice}');
    if (conditionMap.returnAble == 1 && conditionMap.damagePrice != null) {
      tempList.add('damage');
    } else if (conditionMap.returnAble == 0) {
      tempList.add('payment');
    }

    if (tempList.isEmpty) {
      tempList.add('imMerchant');
    }

    return tempList;
  }

  /// status3 - status4 : cancle or
  List<String> userButtongByStatus3() {
    return ['imUser', 'delete'];
  }

  /// status5: sale after
  List<String> userButtonByStatus5() {
    return ['evidence', 'imMerchant'];
  }

  /// 根据条件返回商家订单的按钮
  List<Widget> getMerchantButtons() {
    return [const DSButton(size: DSButtonSize.medium, text: '联系卖家')];
  }
}
