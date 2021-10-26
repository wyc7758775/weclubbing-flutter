import 'package:com_weclubbing_vicpalm/routes/goods/controllers/http_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/api_constants.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/corporate/corporate_rank_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/repositories/corporate_repository.dart';

///企业排名相关服务
mixin CorporateService {
  ///接口实例
  final _corporateRepository = CorporateRepository();

  ///获取企业排名列表
  ///*[]

  Future<List<CorporateRankResponseEntity>> getCorporateList(
      {int? index, String? orderBy, int? limit}) async {
    // final _CorporateRankResponseEntity = <CorporateRankResponseEntity>[];
    // try {
    //   final _result = await _corporateRepository.getCorporateList(
    //     index: index ?? 1,
    //     limit: limit ?? 20,
    //     orderBy: orderBy!,
    //   );
    //   if (_result.result && _result.data != null) {
    //     _CorporateRankResponseEntity.addAll(_result.data!);
    //   }
    // } catch (e) {
    //   Logger().debug(
    //     'CorporateEbtity',
    //     error: e,
    //   );
    // }
    // return _CorporateRankResponseEntity;
    var data = <String, dynamic>{
      'skip': limit,
      'orderBy': orderBy,
      'limit': limit,
      // "type": "country",
      // "merchantCityId": "9",
    };
    final _result = await HttpControl()
        .get<List<CorporateRankResponseEntity>>(ApiProfit.rankings, data: data);
    return _result ?? [];
  }
}
