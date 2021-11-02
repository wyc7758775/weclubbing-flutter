import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/models/agreement_management_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/models/esign_person_sign_info_entity.dart';

/// 数据层服务
mixin EsignService {
  /// 获取协议列表
  /// * 参数
  ///
  /// * [userId] 类型: [String], 必填, userId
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

  /// 获取个人签署信息
  /// * 参数
  ///
  /// * [fileId] 类型: [String], 必填, 文件Id，从协议列表接口中获取
  Future<EsignPersonSignInfoEntity?> getPersonSignInfo(String fileId) async {
    try {
      final result = await ApiClient().getResult<EsignPersonSignInfoEntity>(
          path: EsignApiKeys.getPersonSignInfo,
          query: <String, String>{
            "fileId": fileId,
          });

      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug(
        'getPersonSignInfo',
        error: e,
      );
    }

    return null;
  }
}
