import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/logistics_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/shopping_cart_submit_response_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'repositories.g.dart';

///请求
class OrderRepository extends _OrderApis {
  ///构造
  OrderRepository() : super(ApiClient());
}

///订单相关接口
@RestApi()
abstract class OrderApis {
  ///构造
  factory OrderApis(Dio dio) = _OrderApis;

  /// 获取订单详情
  @GET("/order/batchOrder/info")
  Future<ApiClientResult<OrderInfoEntity>> getOrderInfo(
    //用户id
    @Query("_spi") String _spi,
    //订单编号
    @Query("code") String code,
  );

  /// 获取订单分页
  @GET("/order/batchOrder/memberOrders")
  Future<ApiClientResult<OrderListResponseEntity>> getOrderList(
    //用户id
    @Query("_spi") String _spi,
    //页码 pageLimit
    @Query("pageIndex") String pageIndex,
    //页码 pageLimit
    @Query("pageLimit") String pageLimit, [
    //状态 (1:未付款; 2:待使用、已发货、待发货; 3:售后 )
    @Query("statuses") String? statuses,
    //状态(1:未付款; 2:待使用、已发货、待发货; 5:售后 )
    @Query("status") String? status,
    //订单状态，status=2时，待核销：waiting;待发货：tracking，待收货：receiving
    @Query("statusCode") String? statusCode,
    //关键词 搜索用
    @Query("keyword") String? keyword,
  ]);

  /// 客户取消订单
  @POST("/order/batchOrder/cancel")
  Future<ApiClientResult<String>> cancelOrder(
    //用户id
    @Query("_spi") String _spi,
    //订单编号
    @Query("orderCodes") String orderCodes,
  );

  /// 客户订完完成
  @POST("/order/batchOrder/finish")
  Future<ApiClientResult<String>> finish(
    //用户id
    @Query("_spi") String _spi,
    //订单编号
    @Query("orderCodes") String orderCodes,
  );

  ///物流查询
  @GET("/order/tracking/search")
  Future<ApiClientResult<LogisticsEntity>> search(
    //用户id
    // @Query("_spi") String _spi,
    //订单编号
    @Query("num") String num,
  );

  ///购物车提交获取优惠券列表
  //购物车跳转到结算页后以商家为单位的购物车列表【自动/主动】计算优惠券的最优价格
  @GET("/cloud/vip/system/vip/coupon/calculationCartCoupon")
  Future<ApiClientResult<List<ShoppingCartSubmitResponseEntity>>> getCartCoupon(
    //购买商品的用户code
    @Query("userCode") String userCode,
    //操作类型：首次从购物车调起结算页传0；在结算页操作优惠券重新计算传1，默认0
    @Query("operate") String operate,
    //入参示例：[{storeCode:xxxxxxx,carts:[{cartId:xx,couponIds:[xx,xx]}],couponCodes:[xxxx,xxxx]},{storeCode:xxxxxxx,carts:[{cartId:xx,couponIds:[xx,xx]}],couponCodes:[xxxx,xxxx]}]
    @Query("param") String param,
    //省code（计算运费用）
    @Query("provinceCode") String provinceCode,
  );
}
