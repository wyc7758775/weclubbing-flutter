import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/api_constants.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_vip_counpons_response_entity_entity.dart';

///商品详情提交部分
mixin GoodsSubmitService {
  /// 获取商品会员优惠券，充值卷数据一起在这个接口
  Future<GoodsVipCounponsResponseEntityEntity> getGoodsVipCouponList(
    String eventCode,
    String onshelfCode,
    String productCode,
    String storeCode,
    String userCode,
    String number,
    String skuProperties,
    String couponCodes,
    String provinceCode,
    List<String> couponIds,
  ) async {
    GoodsVipCounponsResponseEntityEntity res =
        GoodsVipCounponsResponseEntityEntity();
    try {
      final _result =
          await ApiClient().getResult<GoodsVipCounponsResponseEntityEntity>(
        path: GoodsApi.vipCoupon,
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'GoodsVipCounponsResponseEntityEntity',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return res;
  }

  ///全民赚佣提交订单
  //     String address,
  //     String lng,
  //     String lat,
  //     String phone,
  //     String linkman,
  //     String provinceName,
  //     String provinceCode,
  //     String cityName,
  //     String cityCode,
  //     String areaName,
  //     String areaCode,
  //     String productCode,
  //     String customerOrderMemo,
  //     String price,
  //     String num,
  //     String productName,
  //     String eventCode,
  //     String onshelfCode,
  //     String skuProperties,
  //     String inviteCode,
  //     List<String> couponIds,
  //     List<String> vipCouponCodes,
  Future<String> rebateEventNewSkuOrder(Map<String, dynamic> params) async {
    String res = '';
    try {
      final _result = await ApiClient().postResult<String>(
        path: GoodsApi.rebateEventSubmit,
        showLoading: true,
        showErrorToast: true,
        query: params,
      );
      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'rebateEventNewSkuOrder',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return res;
  }

  ///原价商品提交订单
  //     String address,
  //     String lng,
  //     String lat,
  //     String phone,
  //     String linkman,
  //     String provinceName,
  //     String provinceCode,
  //     String cityName,
  //     String cityCode,
  //     String areaName,
  //     String areaCode,
  //     String productCode,
  //     String customerOrderMemo,
  //     String price,
  //     String num,
  //     String productName,
  //     String eventCode,
  //     String onshelfCode,
  //     String skuProperties,
  //     String inviteCode,
  //     List<String> couponIds,
  //     List<String> vipCouponCodes,
  Future<String> originalEventNewSkuOrder(Map<String, dynamic> params) async {
    String res = '';
    try {
      final _result = await ApiClient().postResult<String>(
        path: GoodsApi.originalEventSubmit,
        showLoading: true,
        showErrorToast: true,
        query: params,
      );
      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'originalEventNewSkuOrder',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return res;
  }

  ///名片商城提交订单
  //     String address,
  //     String lng,
  //     String lat,
  //     String phone,
  //     String linkman,
  //     String provinceName,
  //     String provinceCode,
  //     String cityName,
  //     String cityCode,
  //     String areaName,
  //     String areaCode,
  //     String productCode,
  //     String customerOrderMemo,
  //     String price,
  //     String num,
  //     String productName,
  //     String eventCode,
  //     String onshelfCode,
  //     String skuProperties,
  //     String inviteCode,
  //     List<String> couponIds,
  //     List<String> vipCouponCodes,
  Future<String> internalRewardSkuOrderNew(Map<String, dynamic> params) async {
    String res = '';
    try {
      final _result = await ApiClient().postResult<String>(
        path: GoodsApi.internalRewardEventSubmit,
        showLoading: true,
        showErrorToast: true,
        query: params,
      );
      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'internalRewardSkuOrderNew',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return res;
  }
}
