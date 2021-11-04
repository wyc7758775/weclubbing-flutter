import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/coupon_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/recharge_cpopon_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/record_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/repositories/coupon_list_repository.dart';

/// 数据层服务
mixin CouponListService {
  final _couponListRepository = CouponListRepository();



  /// 会员卡列表
  Future<ApiClientResult<CouponEntity>>getCouponListService({
    String userCode="",
    String storeCode="",
    int index=1,
    int limit=20,
    String status="",


  }) async {
    try {
      final _result = await _couponListRepository.couponListRepository(
        userCode:userCode,

        storeCode:storeCode,
        status:"1",
        index:index,
        limit:limit,
      );
      if (_result.isDataValid) {
        return _result;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        '',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<CouponEntity>();
  }

  /// 会员卡列表
  Future<ApiClientResult<List<CouponList>>>getcheckPreChangeReturnCouponListService({
    String userCode="",
    String storeCode="",
    String price="",


  }) async {
    try {
      final _result = await _couponListRepository.checkPreChangeReturnCouponListRepository(
        userCode:userCode,
        storeCode:storeCode,
        price:price,

      );
      if (_result.isDataValid) {
        return _result;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        '',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<List<CouponList>>();
  }


  /// 会员卡列表
  Future<ApiClientResult<List<CouponList>>>getcheckPreChangeReturnCouponListSKUService({
    required String userCode,
    required String storeCode,
    required String eventCode,
    required String onshelfCode,
    required String properties,
    required String productCode,
    required String number,
    required String provinceCode,


  }) async {
    final List<CouponList> addressList = [];
    try {
      final _result = await ApiClient()
          .getResult<List<CouponList>>(path: "/cloud/vip/system/vip/coupon/issue/checkSkuReturnCouponList",query: <String,String>{
        "userCode":userCode,
        "storeCode":storeCode,
        "eventCode":eventCode,
        "onshelfCode":onshelfCode,
        "properties":properties,
        "productCode":productCode,
        "number":number,
        "provinceCode":provinceCode,
      });

      print("获取用户可用的预充值优惠券列表" + _result.toJson().toString());

      return _result;


    } catch (error, stackTrace) {
      Logger().debug(
        '',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<List<CouponList>>();
  }



}
