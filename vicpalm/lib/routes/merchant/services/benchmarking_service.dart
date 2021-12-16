import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/merchant_api.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/benchmark_entity.dart';

///标杆商家数据层
mixin BenchmarkingService {
  ///获取标杆商家列表
  Future<List<BenchmarkEntity>> getBenchmark(
      {int? sort,
      String? keyword,
      String? tagCode,
      String? cityID,
      required int page,
      int? limit = 10}) async {
    List<BenchmarkEntity> list = [];
    try {
      final _result = await ApiClient().getResult<List<BenchmarkEntity>>(
          path: MerchantApi.benchmarking,
          query: <String, dynamic>{
            "recommendType": "benchmarking",
            "orderBy": sort == 1 ? "time" : "distance",
            "filter": keyword,
            "tagCode": tagCode,
            "merchantCityId": cityID,
            "skip": (page - 1) * limit!,
            "limit": limit
          });

      if (_result.result && _result.data != null) {
        list = _result.data!;
      }
    } catch (e) {
      Logger().debug(e);
    }
    return list;
  }
}
