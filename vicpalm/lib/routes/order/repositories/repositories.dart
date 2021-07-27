import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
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
}
