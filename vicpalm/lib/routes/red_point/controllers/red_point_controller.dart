import 'dart:async';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/red_point/models/get_red_points_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/red_point/services/red_point_service.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:flutter/foundation.dart';

/// 控制器
class RedPointController extends GetxController with RedPointService {
  /// 初始化
  RedPointController();

  /// 登录控制器
  final _signController = Get.find<SignController>();

  /// 定时器
  Timer? _refreshRedPointsTimer;

  /// 定时器时间间隔
  final _refreshRedPointsDuration = const Duration(minutes: 1);

  /// 定时器锁
  bool _refreshRedPointsLock = false;

  /// 红点模型
  GetRedPointsEntity get redPoint => _redPoint.value;
  final _redPoint = GetRedPointsEntity().obs;

  /// 审核通知-申请人数量
  final groupApplyCount = 0.obs;

  /// 交换名片申请数量
  final exchangeClerkApplyCount = 0.obs;

  /// 企业状态
  final merchantTypeStatus = 0.obs;

  /// 名片申请数量
  final clerkApplyCount = 0.obs;

  /// 推广员收益未读
  final promotionRevenueBillCount = 0.obs;

  /// 企业资质状态
  final dataStatus = 0.obs;

  /// 权限消息未读
  final msgPermissonUnread = 0.obs;

  /// 企业类型
  final merchantType = ''.obs;

  /// 合伙人招聘广告数量
  final jobAdCount = 0.obs;

  /// 雷达消息未读
  final collectMsgCount = 0.obs;

  /// 我的收益未读
  final orderRevenueBillCount = 0.obs;

  /// 系统消息未读
  final msgSystemUnread = 0.obs;

  /// 代理商品-----start

  /// 代理商品-待审核
  final waitingEventCount = 0.obs;

  /// 代理商品-已下架
  final offShelfByAgentEventCount = 0.obs;

  /// 代理商品-待发布
  final waitingReleaseEventCount = 0.obs;

  /// 代理商品-售卖中
  final onShelfEventCount = 0.obs;

  /// 代理商品-----end

  /// 自卖商品------start

  /// 自卖商品-已下架
  final offShelfEventCount = 0.obs;

  /// 自卖商品-未发布
  final unpublishedEventCount = 0.obs;

  /// 自卖商品-待审核
  final selfSellingWaitingEventCount = 0.obs;

  /// 自卖商品-已发布
  final publishedEventCount = 0.obs;

  /// 自卖商品------end

  /// 货源管理------start

  /// 货源管理-已发布
  final publishedProductCount = 0.obs;

  /// 货源管理-已下架
  final offShelfProductCount = 0.obs;

  /// 货源管理-未发布
  final unpublishedProductCount = 0.obs;

  /// 货源管理-代理申请数量
  final agentCount = 0.obs;

  /// 货源管理------end

  /// 商家订单------start

  /// 商家订单-待收货
  final orderBusinessReceiveCount = 0.obs;

  /// 商家订单-待支付
  final orderBusinessPayCount = 0.obs;

  /// 商家订单-售后
  final orderBusinessAfterSaleCount = 0.obs;

  /// 商家订单-待发货
  final orderBusinessDeliverCount = 0.obs;

  /// 商家订单-待核销
  final orderBusinessCancelCount = 0.obs;

  /// 商家订单------end

  /// 用户订单------start

  /// 用户订单-待收货
  final orderUserUnTakeCount = 0.obs;

  /// 用户订单-待支付
  final orderUserUnPayCount = 0.obs;

  /// 用户订单-待核销
  final orderUserUnUsedCount = 0.obs;

  ///
  final orderUserExpressCount = 0.obs;

  /// 用户订单-待发货
  final orderUserUnExpressCount = 0.obs;

  /// 用户订单-售后
  final orderUserAfterSaleCount = 0.obs;

  /// 用户订单------end

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    _init();
  }

  /// 初始化
  @override
  void onClose() {
    super.onClose();
    _close();
  }

  /// 初始化
  Future<void> _init() async {
    refreshRedPoints();
    // 登录状态监听
    _signController.signInNotifier.addListener(() {
      final _isSignIn = _signController.signInNotifier.value;
      if (_isSignIn) {
        refreshRedPoints();
      } else {
        _close();
      }
    });
  }

  /// 销毁
  Future<void> _close() async {
    _getRedPoints(reset: true);
    _stopRefreshRedPointsTask();
  }

  /// 启动、登录监听
  Future<void> refreshRedPoints({
    bool reset = false,
  }) async {
    final _isSignIn = _signController.signInNotifier.value;
    if (_isSignIn) {
      await _getRedPoints(reset: reset);
      _startRefreshRedPointsTask();
    }
  }

  /// 开启定时器
  void _startRefreshRedPointsTask() {
    if (kReleaseMode &&
        (_refreshRedPointsTimer == null || !_refreshRedPointsTimer!.isActive)) {
      _refreshRedPointsTimer = Timer.periodic(_refreshRedPointsDuration, (_) {
        _getRedPoints();
      });
    }
  }

  /// 开启定时器
  void _stopRefreshRedPointsTask() {
    _refreshRedPointsTimer?.cancel();
    _refreshRedPointsTimer = null;
  }

  /// 获取红点数据
  Future<void> _getRedPoints({
    bool reset = false,
  }) async {
    if (!reset && _refreshRedPointsLock) {
      return;
    }
    _refreshRedPointsLock = true;

    GetRedPointsEntity? _result;
    if (reset) {
      _result = GetRedPointsEntity();
    } else {
      _result = await getRedPointsService();
    }
    if (_result != null) {
      _redPoint(_result);

      /// 审核通知-申请人数量
      if (groupApplyCount.value != (_result.groupApplyCount ?? 0)) {
        groupApplyCount(_result.groupApplyCount ?? 0);
      }

      /// 交换名片申请数量
      if (exchangeClerkApplyCount.value !=
          (_result.exchangeClerkApplyCount ?? 0)) {
        exchangeClerkApplyCount(_result.exchangeClerkApplyCount ?? 0);
      }

      /// 企业状态
      if (merchantTypeStatus.value != (_result.merchantTypeStatus ?? 0)) {
        merchantTypeStatus(_result.merchantTypeStatus ?? 0);
      }

      /// 名片申请数量
      if (clerkApplyCount.value != (_result.clerkApplyCount ?? 0)) {
        clerkApplyCount(_result.clerkApplyCount ?? 0);
      }

      /// 推广员收益未读
      if (promotionRevenueBillCount.value !=
          (_result.promotionRevenueBillCount ?? 0)) {
        promotionRevenueBillCount(_result.promotionRevenueBillCount ?? 0);
      }

      /// 企业资质状态
      if (dataStatus.value != (_result.dataStatus ?? 0)) {
        dataStatus(_result.dataStatus ?? 0);
      }

      /// 权限消息未读
      if (msgPermissonUnread.value != (_result.msgPermissonUnread ?? 0)) {
        msgPermissonUnread(_result.msgPermissonUnread ?? 0);
      }

      /// 企业类型
      if (merchantType.value != (_result.merchantType ?? '')) {
        merchantType(_result.merchantType ?? '');
      }

      /// 合伙人招聘广告数量
      if (jobAdCount.value != (_result.jobAdCount ?? 0)) {
        jobAdCount(_result.jobAdCount ?? 0);
      }

      /// 雷达消息未读
      if (collectMsgCount.value != (_result.collectMsgCount ?? 0)) {
        collectMsgCount(_result.collectMsgCount ?? 0);
      }

      /// 我的收益未读
      if (orderRevenueBillCount.value != (_result.orderRevenueBillCount ?? 0)) {
        orderRevenueBillCount(_result.orderRevenueBillCount ?? 0);
      }

      /// 系统消息未读
      if (msgSystemUnread.value != (_result.msgSystemUnread ?? 0)) {
        msgSystemUnread(_result.msgSystemUnread ?? 0);
      }

      /// 代理商品-----start

      /// 代理商品-待审核
      if (waitingEventCount.value != (_result.waitingEventCount ?? 0)) {
        waitingEventCount(_result.waitingEventCount ?? 0);
      }

      /// 代理商品-已下架
      if (offShelfByAgentEventCount.value !=
          (_result.offShelfByAgentEventCount ?? 0)) {
        offShelfByAgentEventCount(_result.offShelfByAgentEventCount ?? 0);
      }

      /// 代理商品-待发布
      if (waitingReleaseEventCount.value !=
          (_result.waitingReleaseEventCount ?? 0)) {
        waitingReleaseEventCount(_result.waitingReleaseEventCount ?? 0);
      }

      /// 代理商品-售卖中
      if (onShelfEventCount.value != (_result.onShelfEventCount ?? 0)) {
        onShelfEventCount(_result.onShelfEventCount ?? 0);
      }

      /// 代理商品-----end

      /// 自卖商品------start

      /// 自卖商品-已下架
      if (offShelfEventCount.value != (_result.offShelfEventCount ?? 0)) {
        offShelfEventCount(_result.offShelfEventCount ?? 0);
      }

      /// 自卖商品-未发布
      if (unpublishedEventCount.value != (_result.unpublishedEventCount ?? 0)) {
        unpublishedEventCount(_result.unpublishedEventCount ?? 0);
      }

      /// 自卖商品-待审核
      if (selfSellingWaitingEventCount.value !=
          (_result.selfSellingWaitingEventCount ?? 0)) {
        selfSellingWaitingEventCount(_result.selfSellingWaitingEventCount ?? 0);
      }

      /// 自卖商品-已发布
      if (publishedEventCount.value != (_result.publishedEventCount ?? 0)) {
        publishedEventCount(_result.publishedEventCount ?? 0);
      }

      /// 自卖商品------end

      /// 货源管理------start

      /// 货源管理-已发布
      if (publishedProductCount.value != (_result.publishedProductCount ?? 0)) {
        publishedProductCount(_result.publishedProductCount ?? 0);
      }

      /// 货源管理-已下架
      if (offShelfProductCount.value != (_result.offShelfProductCount ?? 0)) {
        offShelfProductCount(_result.offShelfProductCount ?? 0);
      }

      /// 货源管理-未发布
      if (unpublishedProductCount.value !=
          (_result.unpublishedProductCount ?? 0)) {
        unpublishedProductCount(_result.unpublishedProductCount ?? 0);
      }

      /// 货源管理-代理申请数量
      if (agentCount.value != (_result.agentCount ?? 0)) {
        agentCount(_result.agentCount ?? 0);
      }

      /// 货源管理------end

      /// 商家订单------start

      /// 商家订单-待收货
      if (orderBusinessReceiveCount.value !=
          (_result.orderBusinessReceiveCount ?? 0)) {
        orderBusinessReceiveCount(_result.orderBusinessReceiveCount ?? 0);
      }

      /// 商家订单-待支付
      if (orderBusinessPayCount.value != (_result.orderBusinessPayCount ?? 0)) {
        orderBusinessPayCount(_result.orderBusinessPayCount ?? 0);
      }

      /// 商家订单-售后
      if (orderBusinessAfterSaleCount.value !=
          (_result.orderBusinessAfterSaleCount ?? 0)) {
        orderBusinessAfterSaleCount(_result.orderBusinessAfterSaleCount ?? 0);
      }

      /// 商家订单-待发货
      if (orderBusinessDeliverCount.value !=
          (_result.orderBusinessDeliverCount ?? 0)) {
        orderBusinessDeliverCount(_result.orderBusinessDeliverCount ?? 0);
      }

      /// 商家订单-待核销
      if (orderBusinessCancelCount.value !=
          (_result.orderBusinessCancelCount ?? 0)) {
        orderBusinessCancelCount(_result.orderBusinessCancelCount ?? 0);
      }

      /// 商家订单------end

      /// 用户订单------start

      /// 用户订单-待收货
      if (orderUserUnTakeCount.value != (_result.orderUserUnTakeCount ?? 0)) {
        orderUserUnTakeCount(_result.orderUserUnTakeCount ?? 0);
      }

      /// 用户订单-待支付
      if (orderUserUnPayCount.value != (_result.orderUserUnPayCount ?? 0)) {
        orderUserUnPayCount(_result.orderUserUnPayCount ?? 0);
      }

      /// 用户订单-待核销
      if (orderUserUnUsedCount.value != (_result.orderUserUnUsedCount ?? 0)) {
        orderUserUnUsedCount(_result.orderUserUnUsedCount ?? 0);
      }

      ///
      if (orderUserExpressCount.value != (_result.orderUserExpressCount ?? 0)) {
        orderUserExpressCount(_result.orderUserExpressCount ?? 0);
      }

      /// 用户订单-待发货
      if (orderUserUnExpressCount.value !=
          (_result.orderUserUnExpressCount ?? 0)) {
        orderUserUnExpressCount(_result.orderUserUnExpressCount ?? 0);
      }

      /// 用户订单-售后
      if (orderUserAfterSaleCount.value !=
          (_result.orderUserAfterSaleCount ?? 0)) {
        orderUserAfterSaleCount(_result.orderUserAfterSaleCount ?? 0);
      }

      /// 用户订单------end
    }

    _refreshRedPointsLock = false;
  }
}
