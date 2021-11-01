import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/models/agreement_management_entity.dart';

/// 数据层服务
mixin EsignService {
  /// 获取协议列表
  Future<ApiClientResult<AgreementManagementEntity>> getAgreementListService(
      {required String userId}) async {
    ApiClientResult<AgreementManagementEntity> _data =
        const ApiClientResult<AgreementManagementEntity>();
    try {
      _data = await ApiClient().getResult<AgreementManagementEntity>(
        path: EsignApiKeys.getAgreementList,
        query: <String, dynamic>{
          'userId': userId,
        },
      );
    } catch (error, stackTrace) {
      Logger().debug(
        'getAgreementListService',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return _data;
  }
}
