import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/models/career_partner_details_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/repositories/career_repository.dart';

/// 数据层服务
mixin CareerPtnDataService {
  final _careerRepository = CareerRepository();


  /// 获取合伙人列表
  Future<ApiClientResult<CareerPartnerDetailsModelEntity>>getCareerPtnData({
    String merchantCode = "",
    String userId = "",
    String merchantUserId = "",

  }) async {
    try {
      final _result = await _careerRepository.getCareerPartnerDetails(merchantCode, userId, merchantUserId);
      if (_result.isDataValid) {
        return _result;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        '合伙人——Service',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<CareerPartnerDetailsModelEntity>();
  }


}
