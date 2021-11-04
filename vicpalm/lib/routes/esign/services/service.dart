import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/models/agreement_management_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/models/esign_person_sign_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/models/esign_store_sign_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/api_constants.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/id_card_info.dart';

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

  /// 判断是否可进行下一步签约，并获取签署链接
  /// * 参数
  ///
  /// * [templateId] 类型: [String], 必填, 模板Id，从协议列表接口中获取
  /// * [userId] 类型: [String], 必填, 用户Id
  /// * [countyCode] 类型: [String], 县级代理Code，区县代理模板时传，从协议列表接口中获取
  ///
  /// * 返回值
  /// * [String?] 返回Sting类型时为签约链接，返回null则不能签约
  Future<String?> getJudgeStatus(
      {required String templateId,
      required String userId,
      String? countyCode}) async {
    try {
      final Map<String, String> params = <String, String>{};
      params["templateId"] = templateId;
      params["userId"] = userId;
      if (countyCode != null) {
        params["countyCode"] = countyCode;
      }

      final result = await ApiClient()
          .getResult<String>(path: EsignApiKeys.getJudgeStatus, query: params);

      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug(
        'getJudgeStatus',
        error: e,
      );
    }

    return null;
  }

  /// 获取企业签署信息
  /// * 参数
  ///
  /// * [fileId] 类型: [String], 必填, 文件Id，从协议列表接口中获取
  Future<EsignStoreSignInfoEntity?> getStoreSignInfo(String fileId) async {
    try {
      final result = await ApiClient().getResult<EsignStoreSignInfoEntity>(
          path: EsignApiKeys.getStoreSignInfo,
          query: <String, String>{
            "fileId": fileId,
          });

      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug(
        'getStoreSignInfo',
        error: e,
      );
    }

    return null;
  }

  ///   configure  0正面 1背面
  /// 扫描身份证
  /// * 参数
  ///
  /// * [url] 类型: [String], 必填, 图片路径
  /// * [configure] 类型: [String], 正反面类型, "face"：人像面， "back"：国徽面
  Future<IdCardInfo?> scanIdCard(
      {required String url, String configure = "face"}) async {
    try {
      final result = await ApiClient().postResult<IdCardInfo>(
          path: ApiProfit.scanIdCard,
          query: <String, String>{
            "imageUrl": url,
            "configure": configure,
          });

      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug(e);
    }

    return IdCardInfo();
  }

  /// （企业）创建/修改企业账号并获取签署链接
  Future<bool> storeProtocolSave({
    required Map<String, String> params,
    bool? loading = true,
  }) async {
    try {
      final _result = await ApiClient().postResult<Map<String, dynamic>>(
        path: EsignApiKeys.storeCreatedOrChangeFlow,
        showLoading: loading ?? false,
        showErrorToast: true,
        query: params,
      );

      return _result.result;
    } catch (error, stackTrace) {
      Logger().debug(
        'storeProtocolSave',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// （个人）创建/修改个人账号/获取签署链接
  Future<bool> personProtocolSave({
    required Map<String, String> params,
    bool? loading = true,
  }) async {
    try {
      final _result = await ApiClient().postResult<Map<String, dynamic>>(
        path: EsignApiKeys.personCreatedOrChangeFlow,
        showLoading: loading ?? false,
        showErrorToast: true,
        query: params,
      );

      return _result.result;
    } catch (error, stackTrace) {
      Logger().debug(
        'personProtocolSave',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }
}
