import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/coupon_entity.dart';

///  优惠券服务
mixin CouponService {
  /// 获取用户可用的预充值优惠券列表
  /// wzj 2022/1/4 17:44
  ///
  /// 参数：
  ///
  /// * [storeCode] 类型: [String], 必填 商家code
  /// * [userCode] 类型: [String], 必填 用户code
  /// * [price] 类型: [String], 选填 要充值的金额
  /// 结果：
  ///
  /// * [GoodsSourceSquareData] - 如果为null则返回空的实体
  ///
  Future<List<CouponList>> getPreChangeCouponList(
      {required String storeCode,
      required String userCode,
      String? price}) async {
    try {
      final result = await ApiClient().getResult<List<CouponList>>(
          path: MemberCardManagerApiKeys.checkPreChangeReturnCouponList,
          query: <String, String>{
            "storeCode": storeCode,
            "userCode": userCode,
            "price": price ?? "0"
          });
      return result.data ?? [];
    } on Exception catch (e) {
      Logger().debug("getPreChangeCouponList", error: e);
    }
    return [];
  }
}
