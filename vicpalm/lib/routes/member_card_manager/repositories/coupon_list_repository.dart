import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/coupon_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_details_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/recharge_cpopon_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/record_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/models/subbranch_list_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'coupon_list_repository.g.dart';

///请求
class CouponListRepository extends _CouponListApis {
  ///构造
  CouponListRepository() : super(ApiClient());
}

///
@RestApi()
abstract class CouponListApis {
  ///构造
  factory CouponListApis(Dio dio) = _CouponListApis;

  /// 会员商家卡片分页(用户端)
  @GET("/cloud/vip/system/vip/coupon/issue/couponPageList")
  Future<ApiClientResult<CouponEntity>> couponListRepository(
      {
        ///用户code
        @Query("userCode")required String userCode,
        ///所属商家code
        @Query("storeCode")required String storeCode,
        ///券状态==> 0：未生效，1：未使用，2：已使用，3：已过期，4：已失效;被禁用,示例(默认)：["0","1"]
        @Query("status")required  String status,
        ///第几页
        @Query("index")required  int index,
        ///每页多少条
        @Query("limit")required  int limit,


      });

  /// 会员商家卡片分页(用户端)
  @GET("/cloud/vip/system/vip/coupon/issue/checkPreChangeReturnCouponList")
  Future<ApiClientResult<List<CouponList>>> checkPreChangeReturnCouponListRepository(
      {
        ///用户code
        @Query("userCode")required String userCode,
        ///所属商家code
        @Query("storeCode")required String storeCode,
        ///券状态==> 0：未生效，1：未使用，2：已使用，3：已过期，4：已失效;被禁用,示例(默认)：["0","1"]
        @Query("price")required  String price,



      });



}
