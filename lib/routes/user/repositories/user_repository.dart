import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import 'package:weclubbing/commons/api_client/api_client.dart';

import 'package:weclubbing/routes/user/models/user_info_response_model.dart';

part 'user_repository.g.dart';

/// 请求
class UserRepository extends _UserApis {
  // ignore: unused_field
  final ApiClient _apiClient;

  /// 初始化
  UserRepository(this._apiClient) : super(_apiClient.dio);
}

/// 请求
@RestApi()
abstract class UserApis {
  /// 初始化
  factory UserApis(Dio dio) = _UserApis;

  /// 用户详情
  @GET("/remote/personal/info")
  Future<UserInfoResponseModel> getUserInfo(
    /// 用户 id
    @Query("userId") String userId,
  );
}
