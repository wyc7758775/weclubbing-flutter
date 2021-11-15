import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/api_keys.dart';

/// C端数据层服务
mixin CService {
  /// 获取拉流地址
  /// wzj 2021/11/12 15:58
  ///
  /// 参数：
  ///
  /// * [rootCode] 类型: [String], 必填 根节点编号
  ///
  /// 结果：
  ///
  /// * [GoodsSourceSquareData] - 如果为null则返回空的实体
  ///
  Future<String> getPullUrl(
      {required String chatroomId,
      required String urlType,
      String? isTra}) async {
    try {
      final _result = await ApiClient().getResult<String>(
          path: LiveApiKeys.getPullUrl,
          query: <String, String>{
            "chatroomId": chatroomId,
            "urlType": urlType,
            "isTra": isTra.toString()
          });
      if (_result.result && _result.data != null) {
        return _result.data!;
      }
    } catch (e) {
      Logger().debug("getPullUrl", error: e);
    }
    return "";
  }
}
