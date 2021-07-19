import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/address_list_response.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/city_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/city_entityntity.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/customer_address_response.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/http.dart';

part 'address_repository.g.dart';

///
class AddressRepository extends _AddressApis {
  ///构造
  AddressRepository() : super(ApiClient());
}

///请求
@RestApi()
abstract class AddressApis {
  ///
  factory AddressApis(Dio dio) = _AddressApis;

  /// 获取全国
  @GET("/city/children")
  Future<ApiClientResult<List<CityEntity>>> getCityList();

  ///  /order/customeraddress/list

  ///获取用户地址列表
  @GET("/order/customeraddress/list")
  Future<AddressListResponse> getAddressList(
    /// 用户标识
    @Query("_spi") String _spi,
  );

  ///获取用户地址列表
  @POST("/order/customeraddress/del")
  Future<CustomerAddressResponse> delAddress(
    /// 用户标识
    @Query("_spi") String _spi,

    /// 地址id
    @Query("id") String id,
  );
}
