import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/address_list_response.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/city.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/city_classification_response_entity.dart';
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

  ///  /order/customeraddress/list

  ///获取用户地址列表
  @GET("/order/customeraddress/list")
  Future<ApiClientResult<AddressListResponse>> getAddressList(
      //用户标识
      // @Query("_spi") String _spi,
      );

  ///删除用户地址
  @POST("/order/customeraddress/del")
  Future<ApiClientResult<CustomerAddressResponse>> delAddress(
    //用户标识
    // @Query("_spi") String _spi,

    //地址id
    @Query("id") String id,
  );

  ///新增用户地址
  @POST("/order/customeraddress/save")
  Future<ApiClientResult<CustomerAddressResponse>> saveAddress(
    //用户标识
    // @Query("_spi") String _spi,

    //详细地址
    @Query("address") String address,

    //收货人
    @Query("linkman") String linkman,

    //联系电话
    @Query("phone") String phone,

    //省份名称
    @Query("provinceName") String provinceName,

    //省份编号
    @Query("provinceCode") String provinceCode,

    //城市名称
    @Query("cityName") String cityName,

    //城市编号
    @Query("cityCode") String cityCode,

    //区名称
    @Query("areaName") String areaName,

    // 区编号
    @Query("areaCode") String areaCode,

    //是否为默认地址  1是默认 0是不默认
    @Query("isDefault") String isDefault,
  );

  ///编辑用户地址
  @POST("/order/customeraddress/save")
  Future<ApiClientResult<CustomerAddressResponse>> editAddress(
    //用户标识
    // @Query("_spi") String _spi,

    //用户标识
    @Query("id") String id,

    //详细地址
    @Query("address") String address,

    //收货人
    @Query("linkman") String linkman,

    //联系电话
    @Query("phone") String phone,

    //省份名称
    @Query("provinceName") String provinceName,

    //省份编号
    @Query("provinceCode") String provinceCode,

    //城市名称
    @Query("cityName") String cityName,

    //城市编号
    @Query("cityCode") String cityCode,

    //区名称
    @Query("areaName") String areaName,

    // 区编号
    @Query("areaCode") String areaCode,

    //是否为默认地址  1是默认 0是不默认
    @Query("isDefault") String isDefault,
  );

  /// 获取34省
  @GET("/remote/city/list")
  Future<ApiClientResult<List<City>>> getCityList({
    // 省份编号
    @Query("pcode") String? pcode,
  });

  /// 通过省code 获取子项
  @GET("/order/city/childrenAll")
  Future<ApiClientResult<List<City>>> getProvinceChildren({
    // 省份编号
    @Query("pcode") String? pcode,
  });

  /// create by 韦斌 on 2021/9/24 15:56
  /// 说明: 获取城市子列表-获取(区或者县)的列表
  @GET("/order/city/children")
  Future<ApiClientResult<List<CountyOrAreaClassifyData>>> getCityChildren({
    // 省份编号
    @Query("pcode") String? pcode,
  });

  /// create by 韦斌 on 2021/9/24 15:39
  /// 说明: 获取城市子列表-包括省市县(区)
  @GET("/order/city/childrenClassification")
  Future<ApiClientResult<List<ProvinceClassifyData>>>
      getCityChildrenClassification({
    // 省份编号
    @Query("pcode") String? pcode,
  });
}
