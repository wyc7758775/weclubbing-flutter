import 'package:com_weclubbing_vicpalm/routes/check_in/models/check_in_service_list_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';

part 'check_in_service_repository.g.dart';

/// 增值服务请求
class CheckInServiceRepository extends _CheckInServiceApis {
  /// 构造
  CheckInServiceRepository() : super(ApiClient());


  void get(){
  }
}

@RestApi()
abstract class CheckInServiceApis {
  /// 构造
  factory CheckInServiceApis(Dio dio) = _CheckInServiceApis;

  /// 获取增值服务列表
  /// type：服务类型merchant
  @GET("/remote/biz/user/merchant/pay/service/list")
  Future<ApiClientResult<List<CheckInServiceListEntity>>> getServiceList(
      @Query("type") String? type,
  );
}
