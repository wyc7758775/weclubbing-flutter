import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

///购物车计算总价
class CartSubmitPriceEntity with JsonConvert<CartSubmitPriceEntity> {
  ///总价
  double? totalPrice;

  ///总原价
  double? totalOrigin;

  ///总分享优惠
  double? totalDiscount;

  ///总物流 费
  double? totalLogistics;

  ///总违约金
  double? totalDamage;

  ///总vip优惠
  double? vipDicount;

  ///总充值优惠
  double? vipBalance;
}
