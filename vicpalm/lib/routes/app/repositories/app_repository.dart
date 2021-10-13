import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';

import 'package:com_weclubbing_vicpalm/routes/app/models/get_config_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/app/models/get_oss_sts_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/app/models/get_rsa_response_entity.dart';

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

  /// 请求加密信息
  @GET("/remote/rsa")
  Future<ApiClientResult<GetRsaResponseData>> getRsa();

  /// 请求配置
  @GET("/remote/config/vars")
  Future<ApiClientResult<GetConfigResponseData>> getConfig();

  /// 请求配置
  @GET("/remote/oss/sts")
  Future<ApiClientResult<GetOssStsResponseData>> getOssSts();
}
