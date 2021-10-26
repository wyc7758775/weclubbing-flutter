import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_details_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/repositories/member_card_details_repository.dart';

/// 数据层服务
mixin MemberCardDetailsService {
  final _memberCardDetailsRepository = MemberCardDetailsRepository();



  /// 会员卡列表
  Future<ApiClientResult<MemberCardDetailsEntity>>getMemberCardListService({
    String userCode="",
    String vipStoreCode="",
  }) async {
    try {

      final _result = await _memberCardDetailsRepository.memberCardDetailsRepository(userCode, vipStoreCode);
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
    return ApiClientResult<MemberCardDetailsEntity>();
  }




}
