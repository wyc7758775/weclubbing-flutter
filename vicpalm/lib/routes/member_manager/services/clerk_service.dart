import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_my_card_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/get_clerk_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/member_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/repositories/clerk_repository.dart';

/// 数据层服务
mixin ClerkService {
  final _clerkRepository = ClerkRepository();


  /// 获取合伙人列表
  Future<ApiClientResult<MemberListModelEntity>>getClerkListAll({
    String merchantCode = "",
    String orderBy = "",
    String orderValue = "",
    String role = "",
    int index = 1,
    int limit = 10,
    String parentUserId = ""
  }) async {
    try {
      final _result = await _clerkRepository.getClerkListAll(merchantCode, orderBy, orderValue, role, index, limit);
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
    return ApiClientResult<MemberListModelEntity>();
  }

  /// 获取合伙人列表
  Future<ApiClientResult<MemberListModelEntity>>getClerkList({
    String merchantCode = "",
    String orderBy = "",
    String orderValue = "",
    String role = "",
    int index = 1,
    int limit = 10,
    String parentUserId = ""
  }) async {
    try {
      final _result = await _clerkRepository.getClerkList(merchantCode, orderBy, orderValue, role, index, limit,parentUserId);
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
    return ApiClientResult<MemberListModelEntity>();
  }
}
