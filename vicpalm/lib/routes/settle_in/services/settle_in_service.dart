import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_item.dart';

/// 数据层服务
mixin SettleInService {
  /// 获取资费列表
  /// wzj 2021/11/9 19:15
  ///
  /// 参数：
  ///
  /// 结果：
  ///
  /// * [List] - 如果为null则返回空的实体
  ///
  Future<List<FeeItem>> getFeeList() async {
    try {
      final result =
          await ApiClient().getResult<List<FeeItem>>(path: SettleInApi.feeList);
      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug(
        'getFeeList',
        error: e,
      );
    }
    return [];
  }
}
