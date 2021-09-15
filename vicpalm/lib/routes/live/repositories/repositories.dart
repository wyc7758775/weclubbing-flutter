import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';

part 'repositories.g.dart';

/// 请求
class LiveRepositories extends _LiveApis {
  /// 构造
  LiveRepositories() : super(ApiClient());
}

/// 请求
@RestApi()
abstract class LiveApis {
  /// 构造
  factory LiveApis(Dio dio) = _LiveApis;
}
