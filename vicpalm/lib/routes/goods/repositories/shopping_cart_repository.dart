import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/event_types_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/shopping_cart_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'shopping_cart_repository.g.dart';

///请求
class ShoppingCartRepository extends _ShoppingCartApis {
  ///构造
  ShoppingCartRepository() : super(ApiClient());
}

///购物车相关接口
@RestApi()
abstract class ShoppingCartApis {
  ///构造
  factory ShoppingCartApis(Dio dio) = _ShoppingCartApis;

  /// 获取购物车
  @GET("/order/cart/listCart")
  Future<ApiClientResult<List<ShoppingCartEntity>>> getCartList(
    //用户id
    @Query("_spi") String _spi,
  );

  /// 删除购物车
  @POST("/order/cart/delCarts")
  Future<ApiClientResult> delCart(
    //用户id
    @Query("_spi") String _spi,

    //ids
    @Query("ids") String ids,
  );

  /// 新增购物车
  @POST("/order/cart/newCart")
  Future<ApiClientResult> addCart(
    //活动code
    @Query("eventCode") String eventCode,

    //sku特征码
    @Query("skuProperties") String skuProperties,

    //上架code
    @Query("onshelfCode") String onshelfCode,

    //购买数量
    @Query("num") int num, {
    //收货地址
    @Query("address") String? address,

    //联系电话
    @Query("phone") String? phone,

    //联系人
    @Query("linkman") String? linkman,

    //订单备注
    @Query("customerOrderMemo") String? customerOrderMemo,

    // 关系人code
    @Query("refUserCode") String? refUserCode,

    //配送起始时间点
    @Query("startDeliveryTime") String? startDeliveryTime,

    // 配送结束时间点
    @Query("endDeliveryTime") String? endDeliveryTime,
  });

  /// 更新购物车数量
  @POST("/order/cart/updateNum")
  Future<void> updateNum(
    //用户id
    @Query("_spi") String _spi,

    //购物车code
    @Query("cartCode") String cartCode,

    //数量
    @Query("num") int num,
  );

  ///获取购物车数量
  @GET("/order/cart/count")
  Future<ApiClientResult<int>> getShoppingCartCount();
}
