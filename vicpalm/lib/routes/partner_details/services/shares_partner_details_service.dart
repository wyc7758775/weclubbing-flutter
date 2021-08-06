import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_my_card_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/get_clerk_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/member_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/repositories/clerk_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/models/shares_partner_details_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/repositories/shares_repository.dart';

/// 数据层服务
mixin SharesPtnDataService {
  final _sharesRepository = SharesRepository();



  /// 获取共享合伙人列表
  Future<ApiClientResult<SharesPartnerDetailsModelEntity>>getSharesPtnData({
    String merchantCode = "",
    String userId = "",
    String merchantUserId = "",
  }) async {
    try {
      final _result = await _sharesRepository.getSharesPartnerDetails(merchantCode, userId, merchantUserId);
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
    return ApiClientResult<SharesPartnerDetailsModelEntity>();
  }
}
