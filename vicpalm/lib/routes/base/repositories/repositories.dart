import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';

part 'repositories.g.dart';

/// 请求
class BaseRepositories extends _BaseApis {
  /// 构造
  BaseRepositories() : super(ApiClient());
}

/// 请求
@RestApi()
abstract class BaseApis {
  /// 构造
  factory BaseApis(Dio dio) = _BaseApis;
}
