import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/agent_details_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/goods_analysis_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/repositories/agent_details_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/repositories/member_card_list_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/models/career_partner_details_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/repositories/career_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/models/subbranch_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/repositories/subbranch_repository.dart';

/// 数据层服务
mixin MemberCardListService {
  final _memberCardListRepository = MemberCardListRepository();



  /// 会员卡列表
  Future<ApiClientResult<MemberCardListEntity>>getMemberCardListService({
    String userCode="",
    int index=1,
    int limit=20,
    String filter="",

  }) async {
    try {

      final _result = await _memberCardListRepository.memberCardListRepository(userCode:userCode, index:index,limit:limit,filter:filter);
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
    return ApiClientResult<MemberCardListEntity>();
  }




}
