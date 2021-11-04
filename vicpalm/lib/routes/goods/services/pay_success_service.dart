import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/api_constants.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_chatroom_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';

/// 支付成功服务层
mixin PaySuccessService {
  /// 猜你喜欢企业
  /// wzj 2021/11/1 14:57
  ///
  /// 参数：
  ///
  ///
  /// 结果：
  ///
  /// * [CompanyInfoMerchant] - 如果为null则返回空的实体
  ///
  Future<CompanyInfoMerchant> guessMerchant() async {
    try {
      final _result = await ApiClient().getResult<List<CompanyInfoMerchant>>(
          path: GoodsApi.guessMerchants,
          query: <String, int>{'size': 1},
          showLoading: true);
      if (_result.data != null) {
        return _result.data![0];
      }
    } on Exception catch (e) {
      Logger().debug('guessMerchant', error: e);
    }
    return CompanyInfoMerchant();
  }

  /// 猜你喜欢直播
  /// wzj 2021/11/1 14:57
  ///
  /// 参数：
  ///
  ///
  /// 结果：
  ///
  /// * [GetChatroomListResponseData] - 如果为null则返回空的列表
  ///
  Future<List<GetChatroomListResponseData>> guessLive() async {
    try {
      final _result = await ApiClient()
          .getResult<List<GetChatroomListResponseData>>(
              path: GoodsApi.guessChatrooms,
              query: <String, int>{'size': 6},
              showLoading: true);
      if (_result.data != null) {
        return _result.data ?? [];
      }
    } on Exception catch (e) {
      Logger().debug('guessMerchant', error: e);
    }
    return [];
  }
}
