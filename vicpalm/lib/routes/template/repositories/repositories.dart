import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';

part 'repositories.g.dart';

/// 请求
class TemplateRepositories extends _TemplateApis {
  /// 构造
  TemplateRepositories() : super(ApiClient());
}

/// 请求
@RestApi()
abstract class TemplateApis {
  /// 构造
  factory TemplateApis(Dio dio) = _TemplateApis;
}
