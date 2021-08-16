import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/member_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/models/career_partner_details_model_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'career_repository.g.dart';

///请求
class CareerRepository extends _CareerApis {
  ///构造
  CareerRepository() : super(ApiClient());
}

///获取合伙人相关接口
@RestApi()
abstract class CareerApis {
  ///构造
  factory CareerApis(Dio dio) = _CareerApis;

  /// 获取合伙人列表
  @GET("/remote/radar/merchant/clerkManagerDetail")
  Future<ApiClientResult<CareerPartnerDetailsModelEntity>> getCareerPartnerDetails(
      ///商家code
      @Query("merchantCode") String merchantCode,


      /// 用户Id
      @Query("userId") String userId,

      /// 商家userId，登录可不传
      @Query("merchantUserId") String merchantUserId,


      );



}
