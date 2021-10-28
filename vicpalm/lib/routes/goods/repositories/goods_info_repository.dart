import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_spec_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_coupons_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'goods_info_repository.g.dart';

/// 请求
class GoodsInfoRepository extends _GoodsInfoApis {
  /// 构造
  GoodsInfoRepository() : super(ApiClient());

  ///
  void get() {}
}

/// 用户模块相关接口
@RestApi()
abstract class GoodsInfoApis {
  /// 构造
  factory GoodsInfoApis(Dio dio) = _GoodsInfoApis;

  /// 获取商品信息
  @GET("/order/event/info")
  Future<ApiClientResult<GetGoodsInfoResponseData>> getGoodsInfo(
    /// 商品代码
    @Query("eventCode") String eventCode,
  );

  /// 获取商品 sku 列表
  @GET("/order/product/specList")
  Future<ApiClientResult<List<GetGoodsSpecListResponseData>>> getGoodsSpecList(
    /// 商品信息中的商品代码
    @Query("productCode") String productCode,
  );

  /// 获取企业中的个人身份状态
  @GET("/order/biz/user/merchant/clerk/status")
  Future<ApiClientResult<int>> getUserStatusOfMerchant(
    /// 商品所属企业代码
    @Query("merchantCode") String merchantCode,

    /// 用户标识
    @Query("userId") String userId,
  );

  /// 获取商品优惠券列表
  @GET("/order/coupon/myCouponList")
  Future<ApiClientResult<List<GoodsCouponsEntity>>> getCouponList(
    /// 商品所属企业代码
    @Query("onshelfCode") String onshelfCode,

    /// 选中的 sku
    @Query("skuProperties") String skuProperties,
  );

  /// 添加浏览记录
  @POST("/order/browsrecord/addStoreBrowRecord")
  Future<void> addStoreBrowRecord(
    /// 浏览标题
    @Query("title") String title,

    /// 活动编号
    @Query("eventCode") String eventCode,
  );

  /// 获取会员系统优惠券
  @GET("/cloud/vip/system/vip/coupon/issue/checkSkuReturnCouponPrice")
  Future<void> getCouponPrice();

  /// 获取用户默认物流地址
  @GET("/order/customeraddress/default")
  Future<void> getCustomerAddress();

  /// 添加物流地址，用于用户第一次填写物流地址的时候，提交订单时候自动帮创建一个物流地址
  @GET("/order/customeraddress/save")
  Future<void> saveCustomerAddress();

  /// 获取商品的物流模板，用于判断物流费用，是否配送等
  @GET("/order/logisticstemple/getProLogisticsInfo")
  Future<ApiClientResult<Map<String, dynamic>>> getProLogisticsInfo(
    /// 商品信息中的商品代码
    @Query("productCode") String productCode,

    /// 收货地址省代码列表
    @Query("provinceCodes") String provinceCodes,
  );
}
