import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/corporate/corporate_rank_response_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'corporate_repository.g.dart';

///企业功能相关接口
class CorporateRepository extends _CorporateApis {
  /// 构造
  CorporateRepository() : super(ApiClient());
}

///请求
@RestApi()
abstract class CorporateApis {
  ///构造
  //factory CorporateApis(Dio dio) = _CorporateApis;

  ///获取企业列表
  @GET("/remote/merchant/list")
  Future<ApiClientResult<List<CorporateRankResponseEntity>>> getCorporateList({
    @Query("index") required int index,
    @Query("orderBy") required String orderBy,
    @Query("limit") required int limit,
  });
}
