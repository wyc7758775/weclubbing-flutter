import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/constants/real_estate_api.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/models/estate_folds.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/models/estate_list.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/models/project_info.dart';

/// 数据层服务
mixin RealEstateServices {
  /// 企业房产项目列表
  /// wzj 2021/10/20 10:23
  ///
  /// 参数：
  ///
  /// * [storeCode] 类型: [String], 必填 根节点编号
  ///
  /// 结果：
  ///
  /// * [EstateList] - 如果为null则返回空的实体
  ///
  Future<EstateList> getEstateList(
      {required String storeCode, String? index, String? limit}) async {
    try {
      final _result = await ApiClient().getResult<EstateList>(
        path: RealEstateApi.estateList,
        query: <String, String>{
          'storeCode': storeCode,
          "pageLimit": limit ?? "5",
          "pageIndex": index ?? "1",
        },
      );
      if (_result.data != null) {
        return _result.data!;
      }
    } catch (e) {
      Logger().debug("getEstateList", error: e);
    }
    return EstateList();
  }

  /// 资料库-商家全部目录及全部文件列表
  /// wzj 2021/10/20 19:44
  ///
  /// 参数：
  ///
  /// * [merchantCode] 类型: [String], 必填 根节点编号
  ///
  /// 结果：
  ///
  /// * [List] - List<EstateFolds>如果为null则返回空的列表
  ///
  Future<List<EstateFolds>> getFolderAppDir(
      {required String merchantCode, int? index, int? limit}) async {
    try {
      final _result = await ApiClient().getResult<List<EstateFolds>>(
        path: RealEstateApi.allFolder,
        query: <String, dynamic>{
          'merchantCode': merchantCode,
          "limit": limit ?? 3,
          "index": index ?? 1,
        },
      );
      if (_result.data != null) {
        return _result.data!;
      }
    } catch (e) {
      Logger().debug("getFolderAppDir", error: e);
    }
    return [];
  }

  /// 项目详情
  /// wzj 2021/10/21 11:05
  ///
  /// 参数：
  ///
  /// * [eventCode] 类型: [String], 必填 活动code
  ///
  /// 结果：
  ///
  /// * [ProjectInfo] - 如果为null则返回空的实体
  ///
  Future<ProjectInfo?> getProjectInfo({required String eventCode}) async {
    try {
      final _result = await ApiClient().getResult<ProjectInfo>(
        path: RealEstateApi.projectInfo,
        query: <String, dynamic>{'eventCode': eventCode},
      );
      return _result.data;
    } catch (e) {
      Logger().debug("getProjectInfo", error: e);
    }
  }
}
