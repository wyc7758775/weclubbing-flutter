import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';

import 'package:com_weclubbing_vicpalm/routes/user/models/user_info_response_model.dart';

part 'user_repository.g.dart';

/// 请求
class UserRepository extends _UserApis {
  /// 构造
  UserRepository() : super(ApiClient());
}

/// 请求
@RestApi()
abstract class UserApis {
  /// 构造
  factory UserApis(Dio dio) = _UserApis;

  /// 用户详情
  @GET("/remote/personal/info")
  Future<UserInfoResponseModel> getUserInfo(
    /// 用户 id
    @Query("userId") String userId,
  );
}
