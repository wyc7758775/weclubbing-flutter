import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/interface.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_buttons_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';

/// 订单item控制器 - 订单状态
/// todo: 命名和文件夹不对应且不贴切
class OrderItemController extends GetxController {
  ///
  OrderItemController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
  }

  /// 0.1. 是否是代理商
  bool isAgentStore({
    required String onshelfStoreCode,
    required String merchantCode,
  }) {
    return onshelfStoreCode == merchantCode;
  }

  /// 0.2. 是否有代理商
  bool hasAgentStore({
    required String onshelfStoreCode,
    required String storeCode,
  }) {
    return onshelfStoreCode != storeCode;
  }

  /// 0.3. 是否渠道商
  bool isChannel({
    required String storeCode,
    required String merchantCode,
  }) {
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

    if (order.items!.isNotEmpty) {
      if (order.items![0].typeCode == 'logistics' &&
          order.addressType == 'merchant') {
        if (hasAgentStore(
                onshelfStoreCode: order.onshelfStoreCode ?? '',
                storeCode: order.storeCode ?? '') &&
            order.isSigned == 0) {
          isStockUp = true;
        }
      }
    }

    return isStockUp;
  }

  /// 0.8 是否显示扫码：商家
  bool isShowCheckJuan(bool isService, bool isAgentStore, bool isChannel) {
    bool isShow = isService && isChannel;
    if (isService && isAgentStore) {
      isShow = true;
    }
    return isShow;
  }

  /// 0.9 是否是物流商品
  bool isShowSign(
      String typeCode, String addressType, bool isAgentStore, bool isChannel) {
    bool isShow = false;
    if (typeCode == 'logistics' && isChannel) {
      isShow = true;

      /// 自买到店不显示发货
      if (addressType == 'merchant' && isAgentStore) {
        isShow = false;
      }
    }
    return isShow;
  }

  /// 1.0 商家 - 是否是自己的发起售后？啥意思 !原代码的注释
  bool isMineAfterSale(
      {required String addressType,
      required String merchantCode,
      required String onshelfStoreCode,
      required String storeCode}) {
    bool isShow = false;
    if (addressType == 'merchant' &&
        isAgentStore(
            onshelfStoreCode: onshelfStoreCode, merchantCode: merchantCode) &&
        isChannel(storeCode: storeCode, merchantCode: merchantCode)) {
      isShow = true;
    }
    return isShow;
  }

  /// 1.1 商家 - 是否已经有物流信息
  bool hasAfterReplys(OrderInfoItemsAfterSale afterSale) {
    bool hasValue = false;
    if (afterSale.replys != null) {
      for (int i = 0; i < afterSale.replys!.length; i++) {
        // todo: 售后是否有物流信息
        if (afterSale.replys![i].typeCode == 'upload_return_info' &&
            afterSale.replys![i].content != null) {
          hasValue = true;
        }
      }
    }
    return hasValue;
  }

  /// 1.2 是否是已经发货的状态
  bool isTakeGoodStatus(int? status, bool? trackingNumberExist) {
    bool isTake = false;
    if (status == 2 && trackingNumberExist == true) {
      isTake = true;
    }

    return isTake;
  }

  /// 1.3 是否显示代理或者核销
  bool isShowAgentInfo(OrderInfoEntity order, OrderBelongToType orderBelongTo) {
    return !hasAgentStore(
            onshelfStoreCode: order.onshelfStoreCode ?? '',
            storeCode: order.storeCode ?? '') &&
        orderBelongTo == OrderBelongToType.user &&
        (order.store != null || order.onshelfStore != null);
  }

  /**
   * 一、获取订单状态描述
   */
  /// @params{status: 订单状态, aftersaleStatus: 售后的状态, endPayTime: 订单截止时间, orderType：当前查看的是商家或者用户角度}
  /// 这里写得太垃圾了， 起码也应该给一个class来规定传进来得参数
  Map<String, Object> getOrderStatusText(
      {int status = 0,
      String addressType = 'user',
      int? afterSaleStatus,
      int? endPayTime,
      int? dueTime,
      int? endTime,
      OrderBelongToType orderType = OrderBelongToType.user,
      String? onshelfStoreCode,
      String? merchantCode,
      String? storeCode,
      bool? trackingNumberExist,
      OrderInfoItemsAfterSale? afterSale,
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
  Map<String, dynamic> orderStatusStategise(int? afterSaleStatus,
      OrderBelongToType? orderType, int? dueTime, int? endTime,
      {required String addressType,
      String? onshelfStoreCode,
      String? merchantCode,
      String? storeCode,
      bool? trackingNumberExist,
      OrderInfoItemsAfterSale? afterSale,
      int? isSigned,
      String typeCode = 'logistics'}) {
    return <String, dynamic>{
      'status0': () {
        return {0: '订单已取消', 1: '超出付款时间/已取消待付款订单'};
      },
      'status1': () {
        return {0: '待支付', 1: 'status1'};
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
        String tempText = '超出付款时间/已取消待付款订单';
        if (afterSale != null) {
          if (afterSale.status == 5) {
            tempText = '售后已完成';
          }
        }
        return {0: '订单已取消', 1: tempText};
      },
      'status5': () {
        final Map<int, String> orderAfterStatusMap =
            orderAfterStatus(afterSaleStatus, 'return_order', dueTime: dueTime);
        return {
          0: orderAfterStatusMap[0].toString(),
          1: orderAfterStatusMap[1].toString(),
        };
      },
    };
  }

  /// 订单售后判断 (get)
  Map<int, String> orderAfterStatus(int? afterSaleStatus, String? typeCode,
      {OrderBelongToType orderType = OrderBelongToType.user,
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
        0: orderType == OrderBelongToType.user ? '售后申请中' : '买家申请$saleTexts',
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
      OrderBelongToType? orderType,
      int? dueTime,
      int? endTime,
      OrderInfoItemsAfterSale? afterSale,
      required String typeCode,
      required String addressType,
      required String onshelfStoreCode,
      required String storeCode,
      required String merchantCode,
      int? isSigned}) {
    // 0. 测试，以后删除
    // afterSale = false;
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
      OrderBelongToType? orderType,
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
      OrderBelongToType? orderType,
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
              orderType: orderType,
              onshelfStoreCode: onshelfStoreCode,
              merchantCode: merchantCode,
              storeCode: storeCode,
              isSigned: isSigned,
              addressType: addressType)[0]
          .toString();
      replenishText = agentStatusText['merchant_$typeCode'](
              orderType: orderType,
              addressType: addressType ?? '',
              dueTime: dueTime ?? 0)[1]
          .toString();
    } else {
      // 自卖
      if (orderType == OrderBelongToType.user) {
        replenishText = 'status2ByService';
      } else if (orderType == OrderBelongToType.business) {
        replenishText = '买家还未到店进行核销，请尽快联系买家到店进行核销！';
      }
    }
    return {0: tagText, 1: replenishText};
  }

  /// 订单状态2 - 实体商品类型 - 到店货源 被 代理商 发布成 物流商品
  Map<int, String> orderStatus2OfEntityProductMerchantLogistice(
      {required OrderBelongToType orderType,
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
      if (orderType == OrderBelongToType.user) {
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
        if (orderType == OrderBelongToType.user) {
          replenishText = "您还未到店进行核销，请尽快到店进行核销！";
        } else if (orderType == OrderBelongToType.business) {
          if (!isGetChannel && isGetAgentStore) {
            replenishText = "买家还未到店进行核销，请尽快联系买家到店进行核销！";
          } else if (isGetChannel && !isGetAgentStore) {
            replenishText = "买家还未到店进行核销";
          }
        }
      } else {
        if (orderType == OrderBelongToType.user) {
          tagText = "备货中2";
          replenishText = "您已成功支付，卖家正在备货中";
        } else if (orderType == OrderBelongToType.business) {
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
      {required OrderBelongToType orderType,
      required String addressType,
      bool isExpress = false,
      String merchantCode = '',
      String onshelfStoreCode = '',
      int isSigned = 1,
      int? dueTime,
      String? storeCode}) {
    String replenishText = '';
    if (orderType == OrderBelongToType.user) {
      final String tempTime = Util.getEndTimeText(dueTime ?? 0);
      // final String tempTime = '1';
      replenishText = '自动核销截止倒计时：$tempTime';
    } else if (orderType == OrderBelongToType.business) {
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
      OrderBelongToType? orderType,
      int? dueTime,
      String? addressType,
      bool? isExpress,
      int? isSigned]) {
    isExpress ??= false;
    String tagText = '';
    String replenishText = '';

    if (orderType == OrderBelongToType.user) {
      tagText = isExpress ? '卖家已发货' : '已付款成功';
      replenishText = isExpress ? '卖家已发货，请确定收货！' : '您已付款成功，商家正在抓紧备货发货中！';
    } else if (orderType == OrderBelongToType.business) {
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
      OrderBelongToType? orderType,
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
    OrderBelongToType? orderType,
    String? onshelfStoreCode,
    String? storeCode,
    String? merchantCode,
  }) {
    final String endTImeData = Util.getEndTimeText(dueTime ?? 0);

    return {0: '已付款成功', 1: endTImeData};
  }

  /// 3.2 订单状态2 - 虚拟商品类型 - 虚拟
  Map<int, String> virtualOfShelf({
    OrderBelongToType? orderType,
    String? onshelfStoreCode,
    String? storeCode,
    String? merchantCode,
    String? typeCode,
    int? dueTime,
    int? endTime,
  }) {
    String replenishText = '';
    if (orderType == OrderBelongToType.user) {
      replenishText = '您已付款成功，商家正在备货发货中！';
    } else if (orderType == OrderBelongToType.business) {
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

  /// 根据条件返回订单的按钮
  List<T> getUserButtons<T>(OrderBelongToType? orderBelongTo,
      {required int status,
      required String typeCode,
      required String addressType,
      required int isSigned,
      required bool trackingNumberExist,
      required int returnAble,
      required int damagePrice,
      required String onshelfStoreCode,
      required String storeCode,
      required String merchantCode,
      OrderInfoItemsAfterSale? afterSale,
      bool isShowAfterAfter = false}) {
    conditionMap = OrderButtonsEntity(
        status,
        typeCode,
        addressType,
        isSigned,
        trackingNumberExist,
        returnAble,
        damagePrice,
        onshelfStoreCode,
        storeCode,
        merchantCode,
        afterSale,
        isShowAfterAfter);

    /// 用户默认的按钮
    List<T> target = []; // 目标数组

    if (orderBelongTo.isNull) {
      orderBelongTo = OrderBelongToType.user;
    }

    if (orderBelongTo == OrderBelongToType.user) {
      target = userButtons() as List<T>;
      if (target.isEmpty) {
        target.add(OrderButtonInUser.pay as T);
      }
    } else if (orderBelongTo == OrderBelongToType.business) {
      target = getMerchantButtons() as List<T>;
    }

    return target;
  }

  /// 用户按钮
  List<OrderButtonInUser> userButtons() {
    if (conditionMap.status == 1) {
      return userButtonsByStatus1();
    } else if (conditionMap.status == 2) {
      return userButtonsByStatus2();
    } else if (conditionMap.status == 3 || conditionMap.status == 4) {
      return userButtonByStatus3();
    } else if (conditionMap.status == 5) {
      return userButtonByStatus5();
    }
    return [];
  }

  /// status1: await pay
  List<OrderButtonInUser> userButtonsByStatus1() {
    return [OrderButtonInUser.pay, OrderButtonInUser.cancel];
  }

  /// status2: pay after ing
  List<OrderButtonInUser> userButtonsByStatus2() {
    String goodType = Util.getGoodsTypeText(conditionMap.typeCode); // 商品类型
    if (goodType == 'EntityProduct') {
      return userButtonsByStatus2InEntityProduct();
    } else if (goodType == 'VirtualProduct') {
      return userButtonsByStatus2InVirtualProduct();
    }
    return [OrderButtonInUser.pay, OrderButtonInUser.imMerchant];
  }

  /// status2: entityProduct
  List<OrderButtonInUser> userButtonsByStatus2InEntityProduct() {
    List<OrderButtonInUser> tempList = [OrderButtonInUser.imMerchant];
    if (isShowService(conditionMap.typeCode, conditionMap.addressType) &&
        hasCodeServie(conditionMap.typeCode, conditionMap.onshelfStoreCode,
            conditionMap.storeCode, conditionMap.isSigned)) {
      tempList.add(OrderButtonInUser.showQr);
    } else if (hasTakeProduct(conditionMap.typeCode, conditionMap.addressType,
        conditionMap.trackingNumberExist)) {
      tempList.add(OrderButtonInUser.affirmReceipt);
    }
    if (tempList.length < 2) {
      tempList.add(OrderButtonInUser.emptyView);
    }

    return tempList;
  }

  /// status2: virtualProduce
  List<OrderButtonInUser> userButtonsByStatus2InVirtualProduct() {
    List<OrderButtonInUser> tempList = [];
    if (conditionMap.returnAble == 1) {
      tempList.add(OrderButtonInUser.damage);
    } else if (conditionMap.returnAble == 0) {
      tempList.add(OrderButtonInUser.payment);
    }

    if (tempList.isEmpty) {
      tempList.add(OrderButtonInUser.imMerchant);
    }

    return tempList;
  }

  /// status3 - status4 : cancel or
  List<OrderButtonInUser> userButtonByStatus3() {
    return [OrderButtonInUser.imUser, OrderButtonInUser.delete];
  }

  /// status5: sale after
  List<OrderButtonInUser> userButtonByStatus5() {
    OrderInfoItemsAfterSale? afterSale = conditionMap.afterSale;
    if (afterSale != null) {
      if ((afterSale.status == 2 || afterSale.status == 4) &&
          afterSale.typeCode == 'return_order') {
        if (conditionMap.typeCode == "logistics" &&
            conditionMap.addressType == "user") {
          if (hasAfterReplys(conditionMap.afterSale!)) {
            return [
              OrderButtonInUser.updateEvidence,
              OrderButtonInUser.imMerchant
            ];
          }
          return [OrderButtonInUser.evidence, OrderButtonInUser.imMerchant];
        }
      }
    }
    return [OrderButtonInUser.imMerchant];
  }

  /// 根据条件返回商家订单的按钮
  List<OrderButtonInMerchant> getMerchantButtons() {
    List<OrderButtonInMerchant> tempList = merchantButtonDefault();
    List<OrderButtonInMerchant> tempButton = [];
    if (conditionMap.status == 1) {
      tempButton = merchantButtonStatus1();
    } else if (conditionMap.status == 2) {
      tempButton = merchantButtonStatus2();
    } else if (conditionMap.status == 3) {
      tempButton = merchantButtonStatus3();
    } else if (conditionMap.status == 4) {
      tempButton = merchantButtonStatus4();
    } else if (conditionMap.status == 5) {
      tempButton = merchantButtonStatus5();
    }

    for (int i = 0; i < tempButton.length; i++) {
      tempList.add(tempButton[i]);
    }

    return tempList;
  }

  /// 商家按钮功能的逻辑
  List<OrderButtonInMerchant> merchantButtonDefault() {
    List<OrderButtonInMerchant> tempButtons = [OrderButtonInMerchant.imUser];
    bool isChannelBool = isChannel(
        storeCode: conditionMap.storeCode,
        merchantCode: conditionMap.merchantCode);
    bool isAgentBool = isAgentStore(
        onshelfStoreCode: conditionMap.onshelfStoreCode,
        merchantCode: conditionMap.merchantCode);
    if (!isChannelBool && isAgentBool) {
      tempButtons.add(OrderButtonInMerchant.imStore);
    } else if (isChannelBool && !isAgentBool) {
      tempButtons.add(OrderButtonInMerchant.imAgent);
    }
    return tempButtons;
  }

  /// 商店按钮 - 状态1
  List<OrderButtonInMerchant> merchantButtonStatus1() {
    return [OrderButtonInMerchant.imUser];
  }

  /// 商店按钮 - 状态2
  List<OrderButtonInMerchant> merchantButtonStatus2() {
    List<OrderButtonInMerchant> tempList = [];
    if (Util.getGoodsTypeText(conditionMap.typeCode) == 'VirtualProduct') {
      tempList = merchantButtonStatus2OfVirtual();
    } else {
      tempList = merchantButtonStatus2OfEntity();
    }
    return tempList;
  }

  /// 商家按钮 - 状态2 实体商品
  List<OrderButtonInMerchant> merchantButtonStatus2OfEntity() {
    List<OrderButtonInMerchant> tempList = [
      OrderButtonInMerchant.imUser,
    ];
    bool isChannelBool = isChannel(
        storeCode: conditionMap.storeCode,
        merchantCode: conditionMap.merchantCode);
    bool isAgentStoreBool = isAgentStore(
        onshelfStoreCode: conditionMap.onshelfStoreCode,
        merchantCode: conditionMap.merchantCode);
    bool isShowServiceBool =
        isShowService(conditionMap.typeCode, conditionMap.addressType);
    bool isShowJuan =
        isShowCheckJuan(isShowServiceBool, isAgentStoreBool, isChannelBool);
    bool isShowSignBool = isShowSign(conditionMap.typeCode,
        conditionMap.addressType, isAgentStoreBool, isChannelBool);

    if (isShowJuan) {
      if (isChannelBool && isAgentStoreBool) {
        tempList.add(OrderButtonInMerchant.checkQr);
      } else if (conditionMap.typeCode == 'service' &&
          conditionMap.addressType == 'merchant' &&
          isChannelBool) {
        tempList.add(OrderButtonInMerchant.checkQr);
      } else if (conditionMap.typeCode == 'logistics' &&
          conditionMap.addressType == 'merchant' &&
          isAgentStoreBool &&
          conditionMap.trackingNumberExist) {
        if (conditionMap.isSigned == 0) {
          tempList.add(OrderButtonInMerchant.signIn);
        } else {
          tempList.add(OrderButtonInMerchant.checkQr);
        }
      }
    }
    if (isShowSignBool && !conditionMap.trackingNumberExist) {
      tempList.add(OrderButtonInMerchant.consignment);
    }

    return tempList;
  }

  /// 商家按钮 - 状态2 虚拟商品
  List<OrderButtonInMerchant> merchantButtonStatus2OfVirtual() {
    List<OrderButtonInMerchant> tempList = [OrderButtonInMerchant.imUser];
    if (isChannel(
            storeCode: conditionMap.storeCode,
            merchantCode: conditionMap.merchantCode) &&
        conditionMap.typeCode == 'virtual') {
      tempList.add(OrderButtonInMerchant.inputCode);
    }
    return tempList;
  }

  /// 商店按钮 - 状态3
  List<OrderButtonInMerchant> merchantButtonStatus3() {
    return [OrderButtonInMerchant.delete];
  }

  /// 商店按钮 - 状态4
  List<OrderButtonInMerchant> merchantButtonStatus4() {
    return [OrderButtonInMerchant.delete];
  }

  /// 商店按钮 - 状态5
  List<OrderButtonInMerchant> merchantButtonStatus5() {
    if (conditionMap.isShowAfterAfter) {
      return merchantButtonStatus5InDetail();
    }
    if (conditionMap.afterSale != null) {
      if ((conditionMap.afterSale?.status == 2 ||
              conditionMap.afterSale?.status == 4) &&
          conditionMap.afterSale?.typeCode == 'return_order' &&
          isMineAfterSale(
            addressType: conditionMap.addressType,
            onshelfStoreCode: conditionMap.onshelfStoreCode,
            storeCode: conditionMap.storeCode,
            merchantCode: conditionMap.merchantCode,
          ) &&
          hasAfterReplys(conditionMap.afterSale!)) {
        return [OrderButtonInMerchant.upAfter];
      }
    }
    return [];
  }

  /// 商家按钮- 状态5 在详情中的显示
  /// todo: 1. 这样子写很难看得懂啊。自己维护都难，思路应该转化成每个按钮出现的时机，而不是跟着用户订单数据来进行判断应该出现什么按钮；
  /// todo: 2. 更改逻辑之后，结果会更加的舒服和耐看
  List<OrderButtonInMerchant> merchantButtonStatus5InDetail() {
    if (conditionMap.afterSale == null) return [];
    if (isChannel(
            storeCode: conditionMap.storeCode,
            merchantCode: conditionMap.merchantCode) &&
        conditionMap.afterSale?.status == 1) {
      return [
        OrderButtonInMerchant.agreeAfter,
        OrderButtonInMerchant.rejectAfter,
      ];
    } else if ((conditionMap.afterSale?.status == 2 ||
            conditionMap.afterSale?.status == 4) &&
        conditionMap.afterSale?.typeCode == 'return_order') {
      if (isMineAfterSale(
              storeCode: conditionMap.storeCode,
              merchantCode: conditionMap.merchantCode,
              onshelfStoreCode: conditionMap.onshelfStoreCode,
              addressType: conditionMap.addressType) &&
          hasAfterReplys(conditionMap.afterSale!)) {
        return [OrderButtonInMerchant.upAfter];
      } else if ([2, 3, 4].contains(conditionMap.afterSale!.status) &&
          conditionMap.afterSale?.typeCode == 'return_order' &&
          isChannel(
              storeCode: conditionMap.storeCode,
              merchantCode: conditionMap.merchantCode)) {
        if (conditionMap.afterSale != null &&
            hasAfterReplys(conditionMap.afterSale!)) {
          return [OrderButtonInMerchant.confirmGet];
        }
      }
    }
    return [];
  }
}
