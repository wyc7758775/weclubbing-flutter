import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// create by 韦斌 on 2021/10/22 16:13
/// 说明: 购物车请求模型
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
class ShoppingRequest with JsonConvert<ShoppingRequest> {
  /// 购物车,例:[{id:购物车id,num:购买数量,address:送货地址,phone:联系电话,linkman:联系人,customerOrderMemo:订单备注,couponIds:优惠券id[1,2,...],storeCode:商家code}...]
  List<dynamic>? carts;

  /// 支付类型编号
  String? frpCode;

  /// 结构示例：[{storeCode:xxx,vipCouponCodes:[code1,code2]}]
  String? vipCouponCodesPram;

  /// openId
  String? openId;

  /// appId
  String? appId;

  /// 支付渠道
  String? channel;

  /// 银行卡号（通联快捷支付必传）
  String? bankCard;

  /// 是否使用余额抵扣。（0、否，1、是）
  int? deductBalance;

  /// 支付密码（使用余额必传）
  int? password;

  /// 支付密码（明文）
  int? cleartext;

  /// 是否是线下付款，1：是，0：否，默认0
  String? isOfflinePay;

  /// 构造函数
  ShoppingRequest({
    this.carts,
    this.frpCode,
    this.vipCouponCodesPram,
    this.openId,
    this.appId,
    this.channel,
    this.bankCard,
    this.deductBalance,
    this.password,
    this.cleartext,
    this.isOfflinePay,
  }) : assert(carts != null && carts.isNotEmpty);
}
