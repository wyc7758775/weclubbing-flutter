import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'freight_repository.g.dart';

/// 运费模板相关接口
class FreightRepository extends _FreightApis {
  /// 构造
  FreightRepository() : super(ApiClient());
}

/// 请求
@RestApi()
abstract class FreightApis {
  ///构造
  factory FreightApis(Dio dio) = _FreightApis;
}
