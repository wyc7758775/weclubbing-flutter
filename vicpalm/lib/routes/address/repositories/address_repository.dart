
import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/http.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/city_entity.dart';

part 'address_repository.g.dart';

class AddressRepository extends _AddressApis{

  AddressRepository() : super(ApiClient());

}

@RestApi()
abstract class AddressApis{

  factory AddressApis(Dio dio) = _AddressApis;

  /// 获取全国
  @GET("/city/children")
  Future<ApiClientResult<List<CityEntity>>> getCityList();

}