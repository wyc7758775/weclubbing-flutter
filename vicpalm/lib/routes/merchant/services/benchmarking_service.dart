import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/benchmark_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/repositories/benchmarking_repository.dart';

///标杆商家数据层
mixin BenchmarkingService {
  final _benchmarkingRepository = BenchmarkingRepository();

  ///获取标杆商家列表
  Future<List<BenchmarkEntity>> getBenchmark(
      {int? sort, String? keyword, String? tagCode, String? cityID}) async {
    //   params.skip = this.pageIndex*this.pageLimit;
    //         params.limit = this.pageLimit;
    List<BenchmarkEntity> list = [];
    try {
      final _result = await _benchmarkingRepository.getBenchmark(
        recommendType: "benchmarking",
        orderBy: sort == 1 ? "time" : "distance",
        filter: keyword,
        tagCode: tagCode,
        merchantCityId: cityID,
      );
      if (_result.result && _result.data != null) {
        list = _result.data!;
      }
    } catch (e) {
      Logger().debug(e);
    }
    return list;
  }
}
