import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/chatroom_info.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/merchant_api.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/models/merchant_info.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

/// C端数据层服务
mixin CService {
  ///
  final _userController = UserController();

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

  /// 获取聊天室详情
  /// wzj 2021/11/12 15:58
  ///
  /// 参数：
  ///
  /// * [id] 类型: [String], 必填 主播用户id
  ///
  /// 结果：
  ///
  /// * [ChatroomInfo] - 如果为null则返回空的实体
  ///
  Future<ChatroomInfo> getChatroomInfo({required String id}) async {
    try {
      final _result = await ApiClient().getResult<ChatroomInfo>(
          path: LiveApiKeys.chatroomInfo,
          query: <String, String>{"userId": id});
      if (_result.result && _result.data != null) {
        return _result.data!;
      }
    } catch (e) {
      Logger().debug("getChatroomInfo", error: e);
    }
    return ChatroomInfo();
  }

  /// 是否关注商家
  /// wzj 2021/11/12 19:58
  ///
  /// 参数：
  ///
  /// * [storeCode] 类型: [String], 必填 主播用户id
  ///
  /// 结果：
  ///
  /// * [bool] - 是否关注
  ///
  Future<bool> isLike({required String storeCode}) async {
    try {
      final _result = await ApiClient().getResult<int>(
          path: LiveApiKeys.isLike,
          query: <String, String>{"storeCode": storeCode});
      if (_result.result && _result.data != null) {
        return _result.data == 0 ? false : true;
      }
    } catch (e) {
      Logger().debug("getChatroomInfo", error: e);
    }
    return false;
  }

  /// 企业详情
  /// wzj 2021/10/15 11:36
  ///
  /// 参数：
  ///
  /// * [code] 类型: [String], 选填企业code 不传就是查自己
  ///
  /// 结果：
  ///
  /// * [MerchantInfo] - 如果为null则返回空的实体
  ///
  Future<MerchantInfo> getMerchantInfo({String? code}) async {
    try {
      final _result = await ApiClient().getResult<MerchantInfo>(
        path: MerchantApi.merchantInfo,
        query: <String, String>{'merchantCode': code ?? ''},
      );
      return _result.data != null ? _result.data! : MerchantInfo();
    } catch (e) {
      Logger().debug("getMerchantInfo", error: e);
    }
    return MerchantInfo();
  }
}
