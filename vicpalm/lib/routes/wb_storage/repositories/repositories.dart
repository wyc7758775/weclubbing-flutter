import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';

part 'repositories.g.dart';

/// 请求
class WBStorageRepositories extends _WBStorageApis {
  /// 构造
  WBStorageRepositories() : super(ApiClient());
}

/// 请求
@RestApi()
abstract class WBStorageApis {
  /// 构造
  factory WBStorageApis(Dio dio) = _WBStorageApis;
}
