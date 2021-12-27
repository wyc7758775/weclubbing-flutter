import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/constants/env.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/constants/pay_api.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/bank_sms_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/bankcark_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/agent_level_request.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/check_in_clerk_365_request.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/check_in_request.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/gift_request.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/member_recharge_request.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/merchant_step_request.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/merchant_type_buy_request.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/order_batch_request.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/product_request.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/red_envelope_request.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/renew_request.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/service_request.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/shopping_request.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/upgrade_request.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/user_pay_request.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/pay_package_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/pay_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/settlement_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/trading_channel_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

/// 数据层服务
mixin PayService {
  ///用户控制器
  final _userController = Get.find<UserController>();

  /// 获取支付链接
  String getPayLink({required Map<String, String> mark}) {
    /// 正式包环境下
    if (!Env().data.debugApiClient) {
      return mark["pay"]!;
    }

    if (_userController.payOff) {
      return mark["noPay"]!;
    } else {
      return mark["pay"]!;
    }
  }

  /// 获取开放交易通道
  Future<TradingChannelResponseData?> getTradingChannel() async {
    try {
      final _result = await ApiClient().getResult<TradingChannelResponseData>(
        path: PayApi.tradingChannel,
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } on Exception catch (e) {
      Logger().debug('getTradingChannel', error: e);
    }

    return null;
  }

  /// 获取银行卡列表
  Future<List<BankcarkListResponseData>> getBankcardList() async {
    try {
      final _result =
          await ApiClient().getResult<List<BankcarkListResponseData>>(
        path: PayApi.bankcardList,
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } on Exception catch (e) {
      Logger().debug('getBankcardList', error: e);
    }

    return [];
  }

  /// 商品支付
  ///
  /// * 参数
  ///

  ///
  ///
  /// * 旧请求方式
  ///
  /// * [orderCode] 类型: String, 必填, 订单编号
  /// * [openId] 类型: String, 必填, openId
  /// * [appId] 类型: String, 必填, appId
  /// * [frpCode] 类型: String, 必填, 支付类型编号
  ///
  /// * [channel] 类型: String, 选填, 支付渠道
  /// * [bankCard] 类型: String, 选填, 银行卡号（通联快捷支付必传）
  /// * [deductBalance] 类型: int, 选填, 是否使用余额。1、是；0、否
  /// * [password] 类型: int, 选填, 支付密码（使用余额必传）
  /// * [cleartext] 类型: int, 选填, 支付密码（明文）
  ///
  /// * 新请求方式
  ///
  /// * [model] 类型: [ProductRequest], 必填, 请求模型
  /// * [showLoading] 类型: [bool], 选填, 是否显示loading
  /// * [showErrorToast] 类型: [bool], 选填, 是否显示错误信息
  Future<PayResponseData?> productPay({
    // required String orderCode,
    // required String openId,
    // required String appId,
    // required String frpCode,
    // String? channel,
    // String? bankCard,
    // int? deductBalance,
    // int? password,
    // int? cleartext,
    required ProductRequest model,
    bool showLoading = false,
    bool showErrorToast = true,
  }) async {
    try {
      assert(model.orderCode != null && model.orderCode!.isNotEmpty);
      assert(model.frpCode != null && model.frpCode!.isNotEmpty);

      final temp = model.toJson();

      final _result = await ApiClient().postResult<PayResponseData>(
        path: getPayLink(mark: PayApi.productPayUrl),
        showLoading: showLoading,
        showErrorToast: showErrorToast,
        query: temp,
        // query: <String, dynamic>{
        //   "orderCode": orderCode,
        //   "openId": openId,
        //   "appId": appId,
        //   "frpCode": frpCode,
        //   "channel": channel,
        //   "bankCard": bankCard,
        //   "deductBalance": deductBalance,
        //   "password": password,
        //   "cleartext": cleartext,
        // },
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } on Exception catch (e) {
      Logger().debug('productPay', error: e);
    }

    return null;
  }

  /// 购物车支付
  ///
  /// * 参数
  ///
  /// * [carts] 类型: String, 必填, 购物车,例:[{id:购物车id,num:购买数量,address:送货地址,phone:联系电话,linkman:联系人,customerOrderMemo:订单备注,couponIds:优惠券id[1,2,...],storeCode:商家code}...]
  /// * [frpCode] 类型: String, 必填, 支付类型编号
  /// * [vipCouponCodesPram] 类型: String, 选填, 结构示例：[{storeCode:xxx,vipCouponCodes:[code1,code2]}]
  /// * [openId] 类型: String, 选填, openId
  /// * [appId] 类型: String, 选填, appId
  /// * [channel] 类型: String, 选填, 支付渠道
  /// * [bankCard] 类型: String, 选填, 银行卡号（通联快捷支付必传）
  /// * [deductBalance] 类型: int, 选填, 是否使用余额抵扣。（0、否，1、是）
  /// * [password] 类型: int, 选填, 支付密码（使用余额必传）
  /// * [cleartext] 类型: int, 选填, 支付密码（明文）
  /// * [isOfflinePay] 类型: String, 选填, 是否是线下付款，1：是，0：否，默认0
  ///
  /// * [model] 类型: [ShoppingRequest], 选填, 请求模型
  /// * [showLoading] 类型: [bool], 选填, 是否显示loading
  /// * [showErrorToast] 类型: [bool], 选填, 是否显示错误信息
  Future<PayResponseData?> shoppingPay({
    // required List<dynamic> carts,
    // required String frpCode,
    // String? vipCouponCodesPram,
    // String? openId,
    // String? appId,
    // String? channel,
    // String? bankCard,
    // int? deductBalance,
    // int? password,
    // int? cleartext,
    // String? isOfflinePay,
    required ShoppingRequest model,
    bool showLoading = true,
    bool showErrorToast = true,
  }) async {
    try {
      assert(model.frpCode != null && model.frpCode!.isNotEmpty);

      final temp = model.toJson();

      final _result = await ApiClient().postResult<PayResponseData>(
          path: getPayLink(mark: PayApi.shoppingPayUrl),
          showLoading: showLoading,
          showErrorToast: showErrorToast,
          query: temp
          // query: <String, dynamic>{
          //   "carts": carts,
          //   "frpCode": frpCode,
          //   "vipCouponCodesPram": vipCouponCodesPram,
          //   "openId": openId,
          //   "appId": appId,
          //   "channel": channel,
          //   "bankCard": bankCard,
          //   "deductBalance": deductBalance,
          //   "password": password,
          //   "cleartext": cleartext,
          //   "isOfflinePay": isOfflinePay,
          // },
          );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } on Exception catch (e) {
      Logger().debug('shoppingPay', error: e);
    }
  }

  /// 入驻支付
  ///
  /// * 参数
  ///
  /// * [stepType] 类型: String, 必填, 支付方式(stepOnlineMore在线多次支付/stepOnlineOnce在线一次支付/stepDeposit定金支付，先线上在线下/stepOfflineOnce线下一次支付)
  /// * [merchantType] 类型: String, 必填, 企业类型(merchant/channel/ultimate)资费列表取
  /// * [checkInType] 类型: String, 必填, 入驻类型(month/quarter/year)
  /// * [frpCode] 类型: String, 必填, frpCode
  /// * [openId] 类型: String, 必填, 用户openid
  /// * [appId] 类型: String, 必填, 小程序appId
  /// * [lng] 类型: double, 必填, 企业城市lng
  /// * [lat] 类型: double, 必填, 企业城市lat
  /// * [name] 类型: String, 必填, 企业名称
  /// * [shortName] 类型: String, 必填, 企业简称
  /// * [phone] 类型: String, 必填, 电话
  /// * [addr] 类型: String, 必填, 地址
  /// * [headimg] 类型: String, 必填, 头像
  /// * [albumBg] 类型: String, 必填, 宣传图
  /// * [clerkHeadimg] 类型: String, 必填, 名片头像
  /// * [clerkPhone] 类型: String, 必填, 名片号码
  ///
  /// * [tagCode] 类型: String, 选填, 行业编码(二选一)
  /// * [tagList] 类型: String, 选填, 行业编码(二选一)
  /// * [bgUrls] 类型: String, 选填, 背景图片
  /// * [openingTime] 类型: String, 选填, 营业时间
  /// * [intro] 类型: String, 选填, 简介
  /// * [ticketCode] 类型: String, 选填, 优惠券编码
  /// * [promoterCode] 类型: String, 选填, 邀请码
  /// * [docs] 类型: String, 选填, 申请文档
  /// * [channel] 类型: String, 选填, 支付渠道
  /// * [clerkFormId] 类型: String, 选填, 拍名片id
  /// * [clerkWx] 类型: String, 选填, 名片微信
  /// * [clerkName] 类型: String, 选填, 名片微信
  /// * [clerkWx] 类型: String, 选填, 名片名称
  /// * [clerkPosition] 类型: String, 选填, 名片职位
  /// * [bankCard] 类型: String, 选填, 银行卡号（通联快捷支付必传）
  /// * [services] 类型: String, 选填, 增值服务列表[{"code":"merchant.public.flow","ticketCode":""}]
  ///
  /// * [model] 类型: [CheckInRequest], 选填, 请求模型
  /// * [showLoading] 类型: [bool], 选填, 是否显示loading
  /// * [showErrorToast] 类型: [bool], 选填, 是否显示错误信息
  Future<PayResponseData?> checkInPay({
    // required String stepType,
    // required String merchantType,
    // required String checkInType,
    // required String frpCode,
    // required String openId,
    // required String appId,
    // required double lng,
    // required double lat,
    // required String name,
    // required String shortName,
    // required String phone,
    // required String addr,
    // required String headimg,
    // required String albumBg,
    // required String clerkHeadimg,
    // required String clerkPhone,
    // String? tagCode,
    // String? tagList,
    // String? bgUrls,
    // String? openingTime,
    // String? intro,
    // String? ticketCode,
    // String? promoterCode,
    // String? docs,
    // String? channel,
    // String? clerkFormId,
    // String? clerkWx,
    // String? clerkName,
    // String? clerkPosition,
    // String? bankCard,
    // String? services,
    required CheckInRequest model,
    bool showLoading = true,
    bool showErrorToast = true,
  }) async {
    try {
      assert(model.frpCode != null && model.frpCode!.isNotEmpty);

      final temp = model.toJson();

      final _result = await ApiClient().postResult<PayResponseData>(
        path: getPayLink(mark: PayApi.checkInPayUrl),
        showLoading: showLoading,
        showErrorToast: showErrorToast,
        query: temp,
        // query: <String, dynamic>{
        //   "stepType": stepType,
        //   "merchantType": merchantType,
        //   "checkInType": checkInType,
        //   "frpCode": frpCode,
        //   "openId": openId,
        //   "appId": appId,
        //   "lng": lng,
        //   "lat": lat,
        //   "name": name,
        //   "shortName": shortName,
        //   "phone": phone,
        //   "addr": addr,
        //   "headimg": headimg,
        //   "albumBg": albumBg,
        //   "clerkHeadimg": clerkHeadimg,
        //   "clerkPhone": clerkPhone,
        //   "tagCode": tagCode,
        //   "tagList": tagList,
        //   "bgUrls": bgUrls,
        //   "openingTime": openingTime,
        //   "intro": intro,
        //   "ticketCode": ticketCode,
        //   "promoterCode": promoterCode,
        //   "docs": docs,
        //   "channel": channel,
        //   "clerkFormId": clerkFormId,
        //   "clerkWx": clerkWx,
        //   "clerkName": clerkName,
        //   "clerkPosition": clerkPosition,
        //   "bankCard": bankCard,
        //   "services": services,
        // },
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } on Exception catch (e) {
      Logger().debug('checkInPay', error: e);
    }
  }

  /// 365名片企业入驻
  ///
  /// * 参数
  ///
  /// * [stepType] 类型: String, 必填, 支付方式(stepOnlineMore在线多次支付/stepOnlineOnce在线一次支付/stepDeposit定金支付，先线上在线下/stepOfflineOnce线下一次支付)
  /// * [checkInType] 类型: String, 必填, 入驻类型(month/quarter/year)
  /// * [frpCode] 类型: String, 必填, 支付方式编码
  /// * [openId] 类型: String, 必填, 用户openid
  /// * [appId] 类型: String, 必填, 小程序appId
  /// * [lng] 类型: double, 必填, 企业城市lng
  /// * [lat] 类型: double, 必填, 企业城市lat
  /// * [name] 类型: String, 必填, 企业名称
  /// * [phone] 类型: String, 必填, 电话
  /// * [addr] 类型: String, 必填, 地址
  /// * [headimg] 类型: String, 必填, 头像
  /// * [clerkHeadimg] 类型: String, 必填, 名片头像
  /// * [clerkPhone] 类型: String, 必填, 名片号码
  ///
  /// * [clerkFormId] 类型: String, 选填, 拍名片id
  /// * [clerkWx] 类型: String, 选填, 名片微信
  /// * [clerkName] 类型: String, 选填, 名片名称
  /// * [clerkPosition] 类型: String, 选填, 名片职位
  /// * [tagCode] 类型: String, 选填, 优惠券编码(二选一)
  /// * [ticketCode] 类型: String, 选填, 优惠券编码
  /// * [promoterCode] 类型: String, 选填, 邀请码
  /// * [channel] 类型: String, 选填, 支付渠道
  /// * [bankCard] 类型: String, 选填, 银行卡号（通联快捷支付必传）
  ///
  /// * [model] 类型: [CheckInClerk365Request], 选填, 请求类
  /// * [showLoading] 类型: [bool], 选填, 是否显示loading
  /// * [showErrorToast] 类型: [bool], 选填, 是否显示错误信息
  Future<PayResponseData?> checkInClerk365Pay({
    // required String stepType,
    // required String checkInType,
    // required String frpCode,
    // required String openId,
    // required String appId,
    // required double lng,
    // required double lat,
    // required String name,
    // required String phone,
    // required String addr,
    // required String headimg,
    // required String clerkHeadimg,
    // required String clerkPhone,
    // String? clerkFormId,
    // String? clerkWx,
    // String? clerkName,
    // String? clerkPosition,
    // String? tagCode,
    // String? ticketCode,
    // String? promoterCode,
    // String? channel,
    // String? bankCard,
    required CheckInClerk365Request model,
    bool showLoading = true,
    bool showErrorToast = true,
  }) async {
    try {
      assert(model.frpCode != null && model.frpCode!.isNotEmpty);

      final temp = model.toJson();

      final _result = await ApiClient().postResult<PayResponseData>(
        path: getPayLink(mark: PayApi.checkInClerk365PayUrl),
        showLoading: showLoading,
        showErrorToast: showErrorToast,
        query: temp,
        // query: <String, dynamic>{
        //   "stepType": stepType,
        //   "checkInType": checkInType,
        //   "frpCode": frpCode,
        //   "openId": openId,
        //   "appId": appId,
        //   "lng": lng,
        //   "lat": lat,
        //   "name": name,
        //   "phone": phone,
        //   "addr": addr,
        //   "headimg": headimg,
        //   "clerkHeadimg": clerkHeadimg,
        //   "clerkPhone": clerkPhone,
        //   "clerkFormId": clerkFormId,
        //   "clerkWx": clerkWx,
        //   "clerkName": clerkName,
        //   "clerkPosition": clerkPosition,
        //   "tagCode": tagCode,
        //   "ticketCode": ticketCode,
        //   "promoterCode": promoterCode,
        //   "channel": channel,
        //   "bankCard": bankCard,
        // },
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } on Exception catch (e) {
      Logger().debug('checkInClerk365Pay', error: e);
    }
  }

  /// 续费支付
  ///
  /// * 参数
  ///
  /// * [stepType] 类型: String, 必填, 支付方式(stepOnlineMore在线多次支付/stepOnlineOnce在线一次支付/stepDeposit定金支付，先线上在线下/stepOfflineOnce线下一次支付)
  /// * [merchantType] 类型: String, 必填, 企业类型(merchant/channel/ultimate)资费列表取
  /// * [type] 类型: String, 必填, 续费类型(month/quarter/year)
  /// * [online] 类型: int, 必填, 线上/线下(1/0)资费列表是否支持
  /// * [frpCode] 类型: String, 必填, 支付方式编码
  /// * [openId] 类型: String, 必填, 用户openid
  /// * [appId] 类型: String, 必填, 小程序appId
  ///
  /// * [ticketCode] 类型: String, 选填, 优惠券编码
  /// * [promoterCode	] 类型: String, 选填, 推广编码
  /// * [channel] 类型: String, 选填, 支付渠道
  /// * [bankCard] 类型: String, 选填, 银行卡号（通联快捷支付必传）
  /// * [services] 类型: String, 选填, 增值服务列表[{"code":"merchant.public.flow","ticketCode":""}]
  ///
  /// * [model] 类型: [RenewRequest], 选填, 是否显示loading
  /// * [showLoading] 类型: [bool], 选填, 是否显示loading
  /// * [showErrorToast] 类型: [bool], 选填, 是否显示错误信息
  Future<PayResponseData?> renewPay({
    // required String stepType,
    // required String merchantType,
    // required String type,
    // required int online,
    // required String frpCode,
    // required String openId,
    // required String appId,
    // String? ticketCode,
    // String? promoterCode,
    // String? channel,
    // String? bankCard,
    // String? services,
    required RenewRequest model,
    bool showLoading = true,
    bool showErrorToast = true,
  }) async {
    try {
      assert(model.frpCode != null && model.frpCode!.isNotEmpty);

      final temp = model.toJson();

      final _result = await ApiClient().postResult<PayResponseData>(
        path: getPayLink(mark: PayApi.renewPayUrl),
        showLoading: showLoading,
        showErrorToast: showErrorToast,
        query: temp,
        // query: <String, dynamic>{
        //   "stepType": stepType,
        //   "merchantType": merchantType,
        //   "type": type,
        //   "online": online,
        //   "frpCode": frpCode,
        //   "openId": openId,
        //   "appId": appId,
        //   "ticketCode": ticketCode,
        //   "promoterCode": promoterCode,
        //   "channel": channel,
        //   "bankCard": bankCard,
        //   "services": services,
        // },
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } on Exception catch (e) {
      Logger().debug('renewPay', error: e);
    }
  }

  /// 升级支付
  ///
  /// * 参数
  ///
  /// * [stepType] 类型: String, 必填, 支付方式(stepOnlineMore在线多次支付/stepOnlineOnce在线一次支付/stepDeposit定金支付，先线上在线下/stepOfflineOnce线下一次支付)
  /// * [merchantType] 类型: String, 必填, 企业类型(merchant/channel/ultimate)资费列表取
  /// * [type] 类型: String, 必填, 续费类型(month/quarter/year)
  /// * [online] 类型: int, 必填, 线上/线下(1/0)资费列表是否支持
  /// * [frpCode] 类型: String, 必填, 支付方式编码
  /// * [openId] 类型: String, 必填, 用户openid
  /// * [appId] 类型: String, 必填, 小程序appId
  ///
  /// * [ticketCode] 类型: String, 选填, 优惠券编码
  /// * [promoterCode] 类型: String, 选填, 邀请码
  /// * [docs] 类型: String, 选填, 申请文档
  /// * [channel] 类型: String, 选填, 支付渠道
  /// * [bankCard] 类型: String, 选填, 银行卡号（通联快捷支付必传）
  /// * [services] 类型: String, 选填, 增值服务列表[{"code":"merchant.public.flow","ticketCode":""}]
  /// * [upgradeType] 类型: String, 选填, 升级方式(默认全额：full全额/difference差价)
  ///
  /// * [model] 类型: [UpgradeRequest], 选填, 请求模型
  /// * [showLoading] 类型: [bool], 选填, 是否显示loading
  /// * [showErrorToast] 类型: [bool], 选填, 是否显示错误信息
  Future<void> upgradePay({
    // required String stepType,
    // required String merchantType,
    // required String type,
    // required int online,
    // required String frpCode,
    // required String openId,
    // required String appId,
    // String? ticketCode,
    // String? promoterCode,
    // String? docs,
    // String? channel,
    // String? bankCard,
    // String? services,
    // String? upgradeType,
    required UpgradeRequest model,
    bool showLoading = true,
    bool showErrorToast = true,
  }) async {
    try {
      assert(model.frpCode != null && model.frpCode!.isNotEmpty);

      final temp = model.toJson();

      final _result = await ApiClient().postResult<Map>(
        path: getPayLink(mark: PayApi.upgradePayUrl),
        showLoading: showLoading,
        showErrorToast: showErrorToast,
        query: temp,
        // query: <String, dynamic>{
        //   "stepType": stepType,
        //   "merchantType": merchantType,
        //   "type": type,
        //   "online": online,
        //   "frpCode": frpCode,
        //   "openId": openId,
        //   "appId": appId,
        //   "ticketCode": ticketCode,
        //   "promoterCode": promoterCode,
        //   "docs": docs,
        //   "channel": channel,
        //   "bankCard": bankCard,
        //   "services": services,
        //   "upgradeType": upgradeType,
        // },
      );

      if (_result.isDataValid) {
        // return _result.data!;
      }
    } on Exception catch (e) {
      Logger().debug('upgradePay', error: e);
    }
  }

  /// 增值服务
  ///
  /// * 参数
  ///
  /// * [stepType] 类型: String, 必填, 支付方式(stepOnlineMore在线多次支付/stepOnlineOnce在线一次支付/stepDeposit定金支付，先线上在线下/stepOfflineOnce线下一次支付)
  /// * [services] 类型: String, 必填, 增值服务列表[{"code":"merchant.public.flow","ticketCode":""}]
  /// * [frpCode] 类型: String, 必填, 支付方式编码
  /// * [openId] 类型: String, 必填, 用户openid
  /// * [appId] 类型: String, 必填, 小程序appId
  ///
  /// * [promoterCode] 类型: String, 选填, 邀请码
  /// * [channel] 类型: String, 选填, 支付渠道
  /// * [bankCard] 类型: String, 选填, 银行卡号（通联快捷支付必传）
  ///
  /// * [model] 类型: [ServiceRequest], 选填, 请求模型
  /// * [showLoading] 类型: [bool], 选填, 是否显示loading
  /// * [showErrorToast] 类型: [bool], 选填, 是否显示错误信息
  Future<PayResponseData?> servicePay({
    // required String stepType,
    // required String services,
    // required String frpCode,
    // required String openId,
    // required String appId,
    // String? promoterCode,
    // String? channel,
    // String? bankCard,
    required ServiceRequest model,
    bool showLoading = true,
    bool showErrorToast = true,
  }) async {
    try {
      assert(model.frpCode != null && model.frpCode!.isNotEmpty);

      final temp = model.toJson();

      final _result = await ApiClient().postResult<PayResponseData>(
        path: getPayLink(mark: PayApi.servicePayUrl),
        showLoading: showLoading,
        showErrorToast: showErrorToast,
        query: temp,
        // query: <String, dynamic>{
        //   "stepType": stepType,
        //   "services": services,
        //   "frpCode": frpCode,
        //   "openId": openId,
        //   "appId": appId,
        //   "promoterCode": promoterCode,
        //   "channel": channel,
        //   "bankCard": bankCard,
        // },
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } on Exception catch (e) {
      Logger().debug('servicePay', error: e);
    }
  }

  /// 入驻分步支付
  ///
  /// * 参数
  ///
  /// * [model] 类型: [MerchantStepRequest], 必填, 请求模型
  ///
  /// * [showLoading] 类型: [bool], 选填, 是否显示loading
  /// * [showErrorToast] 类型: [bool], 选填, 是否显示错误信息
  Future<PayResponseData?> merchantStepPay({
    required MerchantStepRequest model,
    bool showLoading = true,
    bool showErrorToast = true,
  }) async {
    try {
      assert(model.frpCode != null && model.frpCode!.isNotEmpty);

      final temp = model.toJson();

      final _result = await ApiClient().postResult<PayResponseData>(
        path: getPayLink(mark: PayApi.merchantStepPayUrl),
        showLoading: showLoading,
        showErrorToast: showErrorToast,
        query: temp,
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } on Exception catch (e) {
      Logger().debug('merchantStepPay', error: e);
    }
  }

  /// 电子签章支付
  ///
  /// * 参数
  ///
  /// [model] 类型: [UserPayRequest], 必填, 请求模型
  ///
  /// * [showLoading] 类型: [bool], 选填, 是否显示loading
  /// * [showErrorToast] 类型: [bool], 选填, 是否显示错误信息
  Future<void> userPay({
    required UserPayRequest model,
    bool showLoading = true,
    bool showErrorToast = true,
  }) async {
    try {
      assert(model.frpCode != null && model.frpCode!.isNotEmpty);

      final temp = model.toJson();

      final _result = await ApiClient().postResult<Map>(
        path: getPayLink(mark: PayApi.userPayUrl),
        showLoading: showLoading,
        showErrorToast: showErrorToast,
        query: temp,
      );

      if (_result.isDataValid) {
        // return _result.data!;
      }
    } on Exception catch (e) {
      Logger().debug('userPay', error: e);
    }
  }

  /// 企业购买服务
  ///
  /// * 参数
  ///
  /// * [model] 类型: [MerchantTypeBuyRequest], 必填, 请求模型
  ///
  /// * [showLoading] 类型: [bool], 选填, 是否显示loading
  /// * [showErrorToast] 类型: [bool], 选填, 是否显示错误信息
  Future<void> merchantTypeBuyPay({
    required MerchantTypeBuyRequest model,
    bool showLoading = true,
    bool showErrorToast = true,
  }) async {
    try {
      assert(model.frpCode != null && model.frpCode!.isNotEmpty);

      final temp = model.toJson();

      final _result = await ApiClient().postResult<Map>(
        path: getPayLink(mark: PayApi.merchantTypeBuyPayUrl),
        showLoading: showLoading,
        showErrorToast: showErrorToast,
        query: temp,
      );

      if (_result.isDataValid) {
        // return _result.data!;
      }
    } on Exception catch (e) {
      Logger().debug('merchantTypeBuyPay', error: e);
    }
  }

  /// 直播礼物
  ///
  /// * 参数
  ///
  /// * [model] 类型: [GiftRequest], 必填, 请求模型
  ///
  /// * [showLoading] 类型: [bool], 选填, 是否显示loading
  /// * [showErrorToast] 类型: [bool], 选填, 是否显示错误信息
  Future<PayResponseData?> giftPay({
    required GiftRequest model,
    bool showLoading = true,
    bool showErrorToast = true,
  }) async {
    try {
      assert(model.frpCode != null && model.frpCode!.isNotEmpty);

      final temp = model.toJson();

      final _result = await ApiClient().postResult<PayResponseData>(
        path: getPayLink(mark: PayApi.giftPayUrl),
        showLoading: showLoading,
        showErrorToast: showErrorToast,
        query: temp,
      );

      if (_result.result) {
        if (_userController.payOff) {
          if (_result.result) {
            return PayResponseData()..needPay = false;
          }
        } else {
          if (_result.isDataValid) {
            return _result.data!;
          }
        }
      }
    } on Exception catch (e) {
      Logger().debug('giftPay', error: e);
    }
    return null;
  }

  /// 推广升级
  ///
  /// * 参数
  ///
  /// * [model] 类型: [AgentLevelRequest], 必填, 请求模型
  ///
  /// * [showLoading] 类型: [bool], 选填, 是否显示loading
  /// * [showErrorToast] 类型: [bool], 选填, 是否显示错误信息
  Future<void> agentLevelPay({
    required AgentLevelRequest model,
    bool showLoading = true,
    bool showErrorToast = true,
  }) async {
    try {
      assert(model.frpCode != null && model.frpCode!.isNotEmpty);

      final temp = model.toJson();

      final _result = await ApiClient().postResult<Map>(
        path: getPayLink(mark: PayApi.agentLevelPayUrl),
        showLoading: showLoading,
        showErrorToast: showErrorToast,
        query: temp,
      );

      if (_result.isDataValid) {
        // return _result.data!;
      }
    } on Exception catch (e) {
      Logger().debug('agentLevelPay', error: e);
    }
  }

  /// 会员充值支付
  ///
  /// * 参数
  ///
  /// * [model] 类型: [MemberRechargeRequest], 必填, 请求模型
  ///
  /// * [showLoading] 类型: [bool], 选填, 是否显示loading
  /// * [showErrorToast] 类型: [bool], 选填, 是否显示错误信息
  Future<PayResponseData?> memberRechargePay({
    required MemberRechargeRequest model,
    bool showLoading = true,
    bool showErrorToast = true,
  }) async {
    try {
      assert(model.frpCode != null && model.frpCode!.isNotEmpty);

      final temp = model.toJson();

      final _result = await ApiClient().postResult<PayResponseData>(
        path: getPayLink(mark: PayApi.memberRechargePayUrl),
        showLoading: showLoading,
        showErrorToast: showErrorToast,
        query: temp,
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } on Exception catch (e) {
      Logger().debug('memberRechargePay', error: e);
    }
    return null;
  }

  /// 红包支付
  ///
  /// * 参数
  ///
  /// * [model] 类型: [RedEnvelopeRequest], 必填, 请求模型
  ///
  /// * [showLoading] 类型: [bool], 选填, 是否显示loading
  /// * [showErrorToast] 类型: [bool], 选填, 是否显示错误信息
  Future<void> redEnvelopePay({
    required RedEnvelopeRequest model,
    bool showLoading = true,
    bool showErrorToast = true,
  }) async {
    try {
      assert(model.frpCode != null && model.frpCode!.isNotEmpty);

      final temp = model.toJson();

      final _result = await ApiClient().postResult<Map>(
        path: getPayLink(mark: PayApi.redEnvelopePayUrl),
        showLoading: showLoading,
        showErrorToast: showErrorToast,
        query: temp,
      );

      if (_result.isDataValid) {
        // return _result.data!;
      }
    } on Exception catch (e) {
      Logger().debug('redEnvelopePay', error: e);
    }
  }

  /// 获取银行短信
  ///
  /// * 参数
  ///
  /// * [orderCode] 类型: String, 必填, 订单号
  /// * [orderType] 类型: String, 必填, 订单类型
  /// * [payerName] 类型: String, 必填, 用户姓名
  /// * [payerCardNo] 类型: String, 必填, 用户身份证号
  /// * [payerBankCardNo] 类型: String, 必填, 用户银行卡号
  /// * [payerMobile] 类型: String, 必填, 银行卡绑定手机号
  Future<BankSmsResponseData?> getBankSms({
    required String orderCode,
    required String orderType,
    required String payerName,
    required String payerCardNo,
    required String payerBankCardNo,
    required String payerMobile,
  }) async {
    try {
      final _result = await ApiClient().postResult<BankSmsResponseData>(
        path: PayApi.bankSmsUrl,
        query: <String, String>{
          "orderCode": orderCode,
          "orderType": orderType,
          "payerName": payerName,
          "payerCardNo": payerCardNo,
          "payerBankCardNo": payerBankCardNo,
          "payerMobile": payerMobile,
        },
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } on Exception catch (e) {
      Logger().debug('getBankSms', error: e);
    }

    return null;
  }

  /// 验证银行卡短信
  ///
  /// * 参数
  ///
  /// * [orderCode] 类型: String, 必填, 订单号
  /// * [orderType] 类型: String, 必填, 订单类型
  /// * [payerName] 类型: String, 必填, 用户姓名
  /// * [payerCardNo] 类型: String, 必填, 用户身份证号
  /// * [payerBankCardNo] 类型: String, 必填, 用户银行卡号
  /// * [payerMobile] 类型: String, 必填, 银行卡绑定手机号
  /// * [smsCode] 类型: String, 必填, 短信验证码
  ///
  ///
  /// * [showErrorToast] 类型: bool, 选填, 是否显示操作信息
  /// * [showLoading] 类型: bool, 选填, 是否显示loading
  Future<ApiClientResult<BankSmsResponseData>?> verifyBankSms({
    required String orderCode,
    required String orderType,
    required String payerName,
    required String payerCardNo,
    required String payerBankCardNo,
    required String payerMobile,
    required String smsCode,
    bool showErrorToast = false,
    bool showLoading = true,
  }) async {
    try {
      final _result = await ApiClient().postResult<BankSmsResponseData>(
        path: PayApi.verifyBankSmsUrl, // 请求接口
        showErrorToast: showErrorToast, // 是否显示错误
        showLoading: showLoading, // 是否显示loading
        query: <String, String>{
          // 请求的参数
          "orderCode": orderCode,
          "orderType": orderType,
          "payerName": payerName,
          "payerCardNo": payerCardNo,
          "payerBankCardNo": payerBankCardNo,
          "payerMobile": payerMobile,
          "smsCode": smsCode,
        },
      );

      return _result;
    } on Exception catch (e) {
      Logger().debug('verifyBankSms', error: e);
    }

    return null;
  }

  /// 获取类型是pay_package的订单状态
  /// * 参数
  ///
  /// * [code] 类型: [String], 必填, code
  Future<PayPackageResponseData?> getPayPackage({
    required String code,
  }) async {
    try {
      final _result = await ApiClient().getResult<PayPackageResponseData>(
        path: PayApi.payPackageUrl,
        showErrorToast: true,
        query: <String, String>{
          "code": code,
        },
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } on Exception catch (e) {
      Logger().debug('getPayPackage', error: e);
    }

    return null;
  }

  /// 获取类型是user_settlement的订单状态
  ///
  /// * 参数
  ///
  /// * [code] 类型: [String], 必填, code
  Future<SettlementInfoResponseData?> getSettlementInfo({
    required String code,
  }) async {
    try {
      final _result = await ApiClient().getResult<SettlementInfoResponseData>(
        path: PayApi.settlementInfoUrl,
        showErrorToast: true,
        query: <String, String>{
          "code": code,
        },
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } on Exception catch (e) {
      Logger().debug('getSettlementInfo', error: e);
    }

    return null;
  }

  /// 订单合并支付
  /// @orderCodes: 订单编号以逗号相隔
  Future<PayResponseData?> getBatchPayInfo(
      {required OrderBatchRequest params}) async {
    try {
      final _result = await ApiClient().postResult<PayResponseData>(
          path: PayApi.orderBatchPay,
          showErrorToast: true,
          query: <String, String>{
            'orderCodes': params.orderCodes.toString(),
            'frpCode': params.frpCode.toString()
          });
      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error) {
      Logger().debug('getBatchPayInfo->订单合并支付', error: error);
    }
  }
}
