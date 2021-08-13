import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/benchmark_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/http.dart';

part 'benchmarking_repository.g.dart';

///请求
class BenchmarkingRepository extends _BenchmarkingApis {
  ///构造
  BenchmarkingRepository() : super(ApiClient());
}

///用户模块相关接口
@RestApi()
abstract class BenchmarkingApis {
  ///构造
  factory BenchmarkingApis(Dio dio) = _BenchmarkingApis;

  /// 获取推荐企业列表
  @GET("/remote/biz/recommend/merchant/list/filter")
  Future<ApiClientResult<List<BenchmarkEntity>>> getBenchmark({
    // tagCode分类
    @Query("tagCode") String? tagCode,

    // type  local
    @Query("type") String? type,

    // 跳过多少  pageIndex*pageLimit
    @Query("skip") String? skip,

    // 每页多少
    @Query("limit") String? limit,

    // 排序方式   distance   time
    @Query("orderBy") String? orderBy,

    // 过滤字符串
    @Query("filter") String? filter,

    // 推荐类型  benchmarking
    @Query("recommendType") String? recommendType,

    // 省份ID
    @Query("provinceId") String? provinceId,

    // 城市过滤
    @Query("merchantCityId") String? merchantCityId,
  });
}
