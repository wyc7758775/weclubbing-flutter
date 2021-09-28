import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/corporate/corporate_rank_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/repositories/corporate_repository.dart';

///企业排名相关服务
mixin CorporateService {
  ///接口实例
  final _corporateRepository = CorporateRepository();

  Future<List<CorporateRankResponseEntity>> getCorporateList(
      {int? index, String? orderBy, int? limit}) async {
    final _CorporateRankResponseEntity = <CorporateRankResponseEntity>[];
    try {
      final _result = await _corporateRepository.getCorporateList(
        index: index ?? 1,
        limit: limit ?? 20,
        orderBy: orderBy!,
      );
      if (_result.result && _result.data != null) {
        _CorporateRankResponseEntity.addAll(_result.data!);
      }
    } catch (e) {
      Logger().debug(
        'CorporateEbtity',
        error: e,
      );
    }
    return _CorporateRankResponseEntity;
  }
}
