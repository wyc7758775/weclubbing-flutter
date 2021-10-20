import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/merchant_api.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/models/estate_list.dart';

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
        path: MerchantApi.estateList,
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
}
