import 'package:com_weclubbing_vicpalm/routes/payment/models/pay_frpcodes_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/pay_result_wechat_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';

part 'pay_repository.g.dart';

/// 请求
class PayRepository extends _PayApis {
  /// 构造
  PayRepository() : super(ApiClient());
}

/// 请求
@RestApi()
abstract class PayApis {
  /// 构造
  factory PayApis(Dio dio) = _PayApis;

  /// 获取开放的支付通道
  @GET("/remote/settlement/frpCodes")
  Future<ApiClientResult<PayFrpcodesModelEntity>> getPreCodes();

  /// 商品微信支付接口
  @POST("/order/customerorder/unipay_thirdpay")
  Future<ApiClientResult<PayResultWechatEntity>> payProductOrder(
    // 订单code
    @Query("orderCode") String orderCode,
    // 如果需要会员充值则需要密码
    @Query("password") String password,
    // 如果使用会员充值则为1
    @Query("deductBalance") String deductBalance,
    // 支付类型
    @Query("frpCode") String frpCode,
  );

  /// 测试免支付
  @POST("/order/atest/customerorder/unipay_thirdpay_test")
  Future<ApiClientResult<PayResultWechatEntity>> payProductOrderTest(
    // 订单code
    @Query("orderCode") String orderCode,
    // 如果需要会员充值则需要密码
    @Query("password") String password,
    // 如果使用会员充值则为1
    @Query("deductBalance") String deductBalance,
    // 支付类型
    @Query("frpCode") String frpCode,
  );

  /// 购物车订单支付
  @POST("/order/cart/submitCartsPay")
  Future<ApiClientResult<PayResultWechatEntity>> payShoppingCartOrder(
    // 购物车商品数据数组
    @Query("carts") String carts,
    // 会员优惠券数组
    @Query("vipCouponCodesPram") String vipCouponCodesPram,
    // 如果需要会员支付则需要密码
    @Query("password") String password,
    // 如果使用会员充值则为1
    @Query("deductBalance") String deductBalance,
    // 支付类型
    @Query("frpCode") String frpCode,
  );

  /// 购物车订单免支付
  @POST("/remote/atest/callPay")
  Future<ApiClientResult<PayResultWechatEntity>> payShoppingCartOrderTest(
    // 购物车商品数据数组
    @Query("carts") String carts,
    // 会员优惠券数组
    @Query("vipCouponCodesPram") String vipCouponCodesPram,
    // 如果需要会员支付则需要密码
    @Query("password") String password,
    // 如果使用会员充值则为1
    @Query("deductBalance") String deductBalance,
    // 支付类型
    @Query("frpCode") String frpCode,
  );

  // /// 企业入驻订单
  // @POST("/remote/biz/user/merchant/pay/batch/checkin/unipay_thirdpay")
  // Future<ApiClientResult<PayResultWechatEntity>> payCheckInOrder(
  //   // 订单code
  //   String orderCode,
  //   // 如果需要会员支付则需要密码
  //   String password,
  //   // 如果使用会员充值则为1
  //   String deductBalance,
  //   // 支付类型
  //   String frpCode,
  // );
  //
  // /// 企业续费
  // @POST("/remote/biz/user/merchant/pay/batch/renew/unipay_thirdpay")
  // Future<ApiClientResult<PayResultWechatEntity>> payRenewOrder(
  //   // 订单code
  //   String orderCode,
  //   // 如果需要会员支付则需要密码
  //   String password,
  //   // 如果使用会员充值则为1
  //   String deductBalance,
  //   // 支付类型
  //   String frpCode,
  // );
  //
  // /// 企业升级
  // @POST("/remote/biz/user/merchant/pay/batch/upgrade/unipay_thirdpay")
  // Future<ApiClientResult<PayResultWechatEntity>> payUpgradeOrder(
  //   // 订单code
  //   String orderCode,
  //   // 如果需要会员支付则需要密码
  //   String password,
  //   // 如果使用会员充值则为1
  //   String deductBalance,
  //   // 支付类型
  //   String frpCode,
  // );
  //
  // /// 企业增值服务
  // @POST("/remote/biz/user/merchant/pay/batch/service/unipay_thirdpay")
  // Future<ApiClientResult<PayResultWechatEntity>> payServiceOrder(
  //   // 订单code
  //   String orderCode,
  //   // 如果需要会员支付则需要密码
  //   String password,
  //   // 如果使用会员充值则为1
  //   String deductBalance,
  //   // 支付类型
  //   String frpCode,
  // );
  //
  // /// 企业分步支付
  // @POST("/remote/biz/user/merchant/pay/batch/step/unipay_thirdpay")
  // Future<ApiClientResult<PayResultWechatEntity>> payBatchStepOrder(
  //   // 订单code
  //   String orderCode,
  //   // 如果需要会员支付则需要密码
  //   String password,
  //   // 如果使用会员充值则为1
  //   String deductBalance,
  //   // 支付类型
  //   String frpCode,
  // );
  //
  // /// 电子签章
  // @POST("/remote/pay/user/unipay_thirdpay")
  // Future<ApiClientResult<PayResultWechatEntity>> payUserOrder(
  //   // 订单code
  //   String orderCode,
  //   // 如果需要会员支付则需要密码
  //   String password,
  //   // 如果使用会员充值则为1
  //   String deductBalance,
  //   // 支付类型
  //   String frpCode,
  // );
  //
  // /// 礼物支付
  // @POST("/remote/gift/liveGift")
  // Future<ApiClientResult<PayResultWechatEntity>> payGiftOrder(
  //   // 订单code
  //   String orderCode,
  //   // 如果需要会员支付则需要密码
  //   String password,
  //   // 如果使用会员充值则为1
  //   String deductBalance,
  //   // 支付类型
  //   String frpCode,
  // );
  //
  // /// 推广升级支付
  // @POST("/remote/agentlevel/unipay_thirdpay")
  // Future<ApiClientResult<PayResultWechatEntity>> payAgentLevelOrder(
  //   // 订单code
  //   String orderCode,
  //   // 如果需要会员支付则需要密码
  //   String password,
  //   // 如果使用会员充值则为1
  //   String deductBalance,
  //   // 支付类型
  //   String frpCode,
  // );
  //
  // /// 会员充值
  // @POST("/order/merchantMemberBalance/recharge")
  // Future<ApiClientResult<PayResultWechatEntity>> payMemberBalanceOrder(
  //   // 订单code
  //   String orderCode,
  //   // 如果需要会员支付则需要密码
  //   String password,
  //   // 如果使用会员充值则为1
  //   String deductBalance,
  //   // 支付类型
  //   String frpCode,
  // );
  //
  // /// 红包支付
  // @POST("/remote/group/pay/callPay")
  // Future<ApiClientResult<PayResultWechatEntity>> payGroupOrder(
  //   // 订单code
  //   String orderCode,
  //   // 如果需要会员支付则需要密码
  //   String password,
  //   // 如果使用会员充值则为1
  //   String deductBalance,
  //   // 支付类型
  //   String frpCode,
  // );
}
