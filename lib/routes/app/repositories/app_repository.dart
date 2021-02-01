import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import 'package:weclubbing/routes/app/models/rsa_response_model.dart';

part 'app_repository.g.dart';

/// 请求
class AppRepository extends _AppApis {
  // ignore: unused_field
  ///
  final Dio dio;

  /// 初始化
  AppRepository(this.dio) : super(dio);
}

/// 用户模块相关接口
@RestApi()
abstract class AppApis {
  /// 初始化
  factory AppApis(Dio dio) = _AppApis;

  /// 登录请求
  @GET("/remote/rsa")
  Future<RsaResponseModel> getRsa();
}
