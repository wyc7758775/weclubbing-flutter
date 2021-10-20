import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/constants/pay_api.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/bankcark_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/pay_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/trading_channel_response_entity.dart';

/// 数据层服务
mixin PayService {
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
  Future<PayResponseData?> productPay({
    required String orderCode,
    required String openId,
    required String appId,
    required String frpCode,
    String? channel,
    String? bankCard,
    int? deductBalance,
    int? password,
    int? cleartext,
  }) async {
    try {
      final _result = await ApiClient().postResult<PayResponseData>(
        path: PayApi.productPayUrl,
        showLoading: true,
        showErrorToast: true,
        query: <String, dynamic>{
          "orderCode": orderCode,
          "openId": openId,
          "appId": appId,
          "frpCode": frpCode,
          "channel": channel,
          "bankCard": bankCard,
          "deductBalance": deductBalance,
          "password": password,
          "cleartext": cleartext,
        },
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
  Future<void> shoppingPay({
    required List<dynamic> carts,
    required String frpCode,
    String? vipCouponCodesPram,
    String? openId,
    String? appId,
    String? channel,
    String? bankCard,
    int? deductBalance,
    int? password,
    int? cleartext,
    String? isOfflinePay,
  }) async {
    try {
      final _result = await ApiClient().postResult<Map>(
        path: PayApi.shoppingPayUrl,
        query: <String, dynamic>{
          "carts": carts,
          "frpCode": frpCode,
          "vipCouponCodesPram": vipCouponCodesPram,
          "openId": openId,
          "appId": appId,
          "channel": channel,
          "bankCard": bankCard,
          "deductBalance": deductBalance,
          "password": password,
          "cleartext": cleartext,
          "isOfflinePay": isOfflinePay,
        },
      );

      if (_result.isDataValid) {
        // return _result.data!;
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
  Future<void> checkInPay({
    required String stepType,
    required String merchantType,
    required String checkInType,
    required String frpCode,
    required String openId,
    required String appId,
    required double lng,
    required double lat,
    required String name,
    required String shortName,
    required String phone,
    required String addr,
    required String headimg,
    required String albumBg,
    required String clerkHeadimg,
    required String clerkPhone,
    String? tagCode,
    String? tagList,
    String? bgUrls,
    String? openingTime,
    String? intro,
    String? ticketCode,
    String? promoterCode,
    String? docs,
    String? channel,
    String? clerkFormId,
    String? clerkWx,
    String? clerkName,
    String? clerkPosition,
    String? bankCard,
    String? services,
  }) async {
    try {
      final _result = await ApiClient().postResult<Map>(
        path: PayApi.checkInPayUrl,
        query: <String, dynamic>{
          "stepType": stepType,
          "merchantType": merchantType,
          "checkInType": checkInType,
          "frpCode": frpCode,
          "openId": openId,
          "appId": appId,
          "lng": lng,
          "lat": lat,
          "name": name,
          "shortName": shortName,
          "phone": phone,
          "addr": addr,
          "headimg": headimg,
          "albumBg": albumBg,
          "clerkHeadimg": clerkHeadimg,
          "clerkPhone": clerkPhone,
          "tagCode": tagCode,
          "tagList": tagList,
          "bgUrls": bgUrls,
          "openingTime": openingTime,
          "intro": intro,
          "ticketCode": ticketCode,
          "promoterCode": promoterCode,
          "docs": docs,
          "channel": channel,
          "clerkFormId": clerkFormId,
          "clerkWx": clerkWx,
          "clerkName": clerkName,
          "clerkPosition": clerkPosition,
          "bankCard": bankCard,
          "services": services,
        },
      );

      if (_result.isDataValid) {
        // return _result.data!;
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
  Future<void> checkInClerk365Pay({
    required String stepType,
    required String checkInType,
    required String frpCode,
    required String openId,
    required String appId,
    required double lng,
    required double lat,
    required String name,
    required String phone,
    required String addr,
    required String headimg,
    required String clerkHeadimg,
    required String clerkPhone,
    String? clerkFormId,
    String? clerkWx,
    String? clerkName,
    String? clerkPosition,
    String? tagCode,
    String? ticketCode,
    String? promoterCode,
    String? channel,
    String? bankCard,
  }) async {
    try {
      final _result = await ApiClient().postResult<Map>(
        path: PayApi.checkInClerk365PayUrl,
        query: <String, dynamic>{
          "stepType": stepType,
          "checkInType": checkInType,
          "frpCode": frpCode,
          "openId": openId,
          "appId": appId,
          "lng": lng,
          "lat": lat,
          "name": name,
          "phone": phone,
          "addr": addr,
          "headimg": headimg,
          "clerkHeadimg": clerkHeadimg,
          "clerkPhone": clerkPhone,
          "clerkFormId": clerkFormId,
          "clerkWx": clerkWx,
          "clerkName": clerkName,
          "clerkPosition": clerkPosition,
          "tagCode": tagCode,
          "ticketCode": ticketCode,
          "promoterCode": promoterCode,
          "channel": channel,
          "bankCard": bankCard,
        },
      );

      if (_result.isDataValid) {
        // return _result.data!;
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
  Future<void> renewPay({
    required String stepType,
    required String merchantType,
    required String type,
    required int online,
    required String frpCode,
    required String openId,
    required String appId,
    String? ticketCode,
    String? promoterCode,
    String? channel,
    String? bankCard,
    String? services,
  }) async {
    try {
      final _result = await ApiClient().postResult<Map>(
        path: PayApi.renewPayUrl,
        query: <String, dynamic>{
          "stepType": stepType,
          "merchantType": merchantType,
          "type": type,
          "online": online,
          "frpCode": frpCode,
          "openId": openId,
          "appId": appId,
          "ticketCode": ticketCode,
          "promoterCode": promoterCode,
          "channel": channel,
          "bankCard": bankCard,
          "services": services,
        },
      );

      if (_result.isDataValid) {
        // return _result.data!;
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
  Future<void> upgradePay({
    required String stepType,
    required String merchantType,
    required String type,
    required int online,
    required String frpCode,
    required String openId,
    required String appId,
    String? ticketCode,
    String? promoterCode,
    String? docs,
    String? channel,
    String? bankCard,
    String? services,
    String? upgradeType,
  }) async {
    try {
      final _result = await ApiClient().postResult<Map>(
        path: PayApi.upgradePayUrl,
        query: <String, dynamic>{
          "stepType": stepType,
          "merchantType": merchantType,
          "type": type,
          "online": online,
          "frpCode": frpCode,
          "openId": openId,
          "appId": appId,
          "ticketCode": ticketCode,
          "promoterCode": promoterCode,
          "docs": docs,
          "channel": channel,
          "bankCard": bankCard,
          "services": services,
          "upgradeType": upgradeType,
        },
      );

      if (_result.isDataValid) {
        // return _result.data!;
      }
    } on Exception catch (e) {
      Logger().debug('upgradePay', error: e);
    }
  }

  /// 增值服务
  Future<void> servicePay() async {}

  /// 入驻分步支付
  Future<void> merchantStepPay() async {}

  /// 电子签章支付
  Future<void> userPay() async {}

  /// 企业购买服务
  Future<void> merchantTypeBuyPay() async {}

  /// 直播礼物
  Future<void> giftPay() async {}

  /// 推广升级
  Future<void> agentLevelPay() async {}

  /// 会员充值支付
  Future<void> memberRechargePay() async {}

  /// 红包支付
  Future<void> redEnvelopePay() async {}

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
  Future<void> getBankSms({
    required String orderCode,
    required String orderType,
    required String payerName,
    required String payerCardNo,
    required String payerBankCardNo,
    required String payerMobile,
  }) async {
    try {
      final _result = await ApiClient().postResult<Map>(
        path: PayApi.upgradePayUrl,
        query: <String, dynamic>{
          "orderCode": orderCode,
          "orderType": orderType,
          "payerName": payerName,
          "payerCardNo": payerCardNo,
          "payerBankCardNo": payerBankCardNo,
          "payerMobile": payerMobile,
        },
      );

      if (_result.isDataValid) {
        // return _result.data!;
      }
    } on Exception catch (e) {
      Logger().debug('getBankSms', error: e);
    }
  }
}
