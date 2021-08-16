import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/agent_details_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/goods_analysis_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/repositories/agent_details_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/models/career_partner_details_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/repositories/career_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/models/subbranch_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/repositories/subbranch_repository.dart';

/// 数据层服务
mixin SubbranchService {
  final _subbranchRepository = SubbranchRepository();



  /// 分店列表
  Future<ApiClientResult<SubbranchListEntity>>getSubbranchListService({
    String merchantCode="",
    String index="",
    String limit="",
    String orderBy="",
    String orderValue="",
    int startTime=0,
    int endTime=9999999999999,

  }) async {
    try {

      final _result = await _subbranchRepository.getSubbranchWithTimeRepository(merchantCode, index,limit,orderBy,orderValue,startTime,endTime);
      if (_result.isDataValid) {
        return _result;
      }


    } catch (error, stackTrace) {
      Logger().debug(
        '',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<SubbranchListEntity>();
  }

  /// 分店列表
  Future<ApiClientResult<SubbranchListEntity>>searchSubbranchListService({
    String merchantCode="",
    String index="",
    String limit="",
    String orderBy="",
    String orderValue="",
    String searchValue=""
  }) async {
    try {

      final _result = await _subbranchRepository.searchSubbranchRepository(merchantCode, index,limit,orderBy,orderValue,searchValue);
      if (_result.isDataValid) {
        return _result;
      }


    } catch (error, stackTrace) {
      Logger().debug(
        '',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<SubbranchListEntity>();
  }


}
