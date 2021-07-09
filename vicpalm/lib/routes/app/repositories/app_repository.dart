import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';

import 'package:com_weclubbing_vicpalm/routes/app/models/rsa_response_entity.dart';

part 'app_repository.g.dart';

/// 请求
class AppRepository extends _AppApis {
  /// 构造
  AppRepository() : super(ApiClient());
}

/// 用户模块相关接口
@RestApi()
abstract class AppApis {
  /// 构造
  factory AppApis(Dio dio) = _AppApis;

  /// 登录请求
  @GET("/remote/rsa")
  Future<ApiClientResult<RsaResponseData>> getRsa();
}
