import 'dart:convert';
import 'dart:io';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/event_types_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/chatroom_info.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/gift_info.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/inre_ward_response.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_detail_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/merchant_clerk.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/merchant_api.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/models/merchant_info.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/api_constants.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_collection_controller.dart';
import 'package:dio_http_cache/dio_http_cache.dart';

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

  /// 添加收藏
  ///
  /// wzj 2021/10/28 9:56
  ///
  /// 参数：
  ///
  /// * [contentCode] 类型: [String], 必填 内容code(企业、商品、游记时为编号，资讯、动态则为ID)
  /// * [type] 类型: [CollectionType], 必填 类型(企业：company，商品：event,资讯：article，动态：news
  ///
  /// 结果：
  ///
  /// * [bool] - 是否成功
  ///
  Future<bool> addCollection(
    String contentCode,
    CollectionType type,
  ) async {
    bool result = false;
    String str = type == CollectionType.news
        ? "news"
        : type == CollectionType.event
            ? "event"
            : type == CollectionType.company
                ? "company"
                : type == CollectionType.article
                    ? "article"
                    : "";
    try {
      final queryParameters = <String, dynamic>{
        'contentCode': contentCode,
        'type': str
      };
      final _result = await ApiClient()
          .postResult<dynamic>(path: ApiProfit.collect, query: queryParameters);
      result = _result.result;
    } catch (error, stackTrace) {
      Logger().debug(
        'addCollection',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return result;
  }

  /// 取消收藏
  /// wzj 2021/11/24 14:40
  ///
  /// 参数：
  ///
  /// * [contentCode] 类型: [String], 必填 内容code(企业、商品、游记时为编号，资讯、动态则为ID)
  /// * [type] 类型: [CollectionType], 必填 类型(企业：company，商品：event,资讯：article，动态：news
  ///
  /// 结果：
  ///
  /// * [bool] - 是否成功
  ///
  Future<bool> cancelCollection(
      {required String contentCode, required CollectionType type}) async {
    String str = type == CollectionType.news
        ? "news"
        : type == CollectionType.event
            ? "event"
            : type == CollectionType.company
                ? "company"
                : type == CollectionType.article
                    ? "article"
                    : "";
    final queryParameters = <String, dynamic>{
      'contentCode': contentCode,
      'type': str,
    };
    try {
      final _result = await ApiClient().postResult<dynamic>(
          path: ApiProfit.cancelCollect, query: queryParameters);
      return _result.result;
    } catch (error, stackTrace) {
      Logger().debug(
        'cancelCollection',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 获取直播详情数据
  Future<LiveDetailEntity> getDetails(
      {required String chatroomId,
      required String index,
      required String limit}) async {
    try {
      final _result = await ApiClient().getResult<LiveDetailEntity>(
          path: LiveApiKeys.getDetails,
          query: <String, String>{
            "chatroomId": chatroomId,
            "index": index,
            "limit": limit,
          });
      if (_result.result && _result.data != null) {
        return _result.data!;
      }
    } catch (e) {
      Logger().debug("getDetails", error: e);
    }
    return LiveDetailEntity();
  }

  /// 关联企业名片列表
  /// wzj 2021/11/17 11:21
  ///
  /// 参数：
  ///
  /// * [storeCode] 类型: [String], 必填 商家code
  ///
  /// 结果：
  ///
  /// * [List] - 如果为null则返回空的实体
  ///
  Future<List<MerchantClerk>> getMerchantClerkList(
      {required String storeCode, required String userId}) async {
    try {
      final queryParameters = <String, dynamic>{
        'userId': userId,
        'storeCode': storeCode
      };
      final _result = await ApiClient().getResult<List<MerchantClerk>>(
          path: LiveApiKeys.merchantClerkList, query: queryParameters);
      return _result.data == null ? [] : _result.data!;
    } catch (error, stackTrace) {
      Logger().debug(
        'getMerchantClerkList',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return [];
  }

  ///  获取商家上架商品分类列表
  ///  wzj 2021/9/29 10:07
  ///
  ///  参数：
  /// * [storeCode] 类型: [String], 必填 商家code
  ///
  /// 结果：
  ///
  /// * [EventTypesEntity] - null 时返回空的EventTypesEntity实体
  ///
  Future<EventTypesEntity> getEventTypes(
      {required String code, String? typeCode}) async {
    try {
      final queryParameters = <String, dynamic>{
        'storeCode': code,
        'countEvent': '0',
        'excludeEmpty': '1',
        'statuses': '[1]',
        "productStatuses": "[1]",
        'typeCodes': typeCode
      };
      final _result = await ApiClient().getResult<EventTypesEntity>(
          path: LiveApiKeys.eventTypes, query: queryParameters);
      return _result.data != null ? _result.data! : EventTypesEntity();
    } on Exception catch (e) {
      Logger().debug(
        'getEventTypes',
        error: e,
      );
    }
    return EventTypesEntity();
  }

  ///  名片商城
  ///  wzj 2021年11月18日19:13:52
  ///
  ///  参数：
  /// * [storeCode] 类型: [String], 必填 选择的商家code productStoreCode
  /// * [productStoreCode] 类型: [String], 选填 直播间商家code
  /// * [typeCode] 类型: [String], 选填 分类code
  ///
  /// 结果：
  ///
  /// * [EventTypesEntity] - null 时返回空的EventTypesEntity实体
  ///
  Future<InreWardResponse> internalRewardEventPage({
    required String storeCode,
    String? productStoreCode,
    String? typeCode,
    String? pageIndex,
    String? pageLimit,
  }) async {
    try {
      final queryParameters = <String, dynamic>{
        'storeCode': storeCode,
        "productStoreCode": productStoreCode,
        'categoryCode': typeCode,
        "pageIndex": pageIndex ?? "1",
        "pageLimit": pageLimit ?? "10",
      };

      ///  ios屏蔽虚拟商品
      if (Platform.isIOS) {
        queryParameters.addAll(<String, dynamic>{
          "excludedProductTypeCodes": json.encode(['virtual']),
          "hidden": 0,
        });
        //ios相关代码
      }
      final _result = await ApiClient().getResult<InreWardResponse>(
        path: LiveApiKeys.eventList,
        query: queryParameters,
        options: buildCacheOptions(
          const Duration(minutes: 5),
          primaryKey: 'internalRewardEventPage',
          subKey: queryParameters.toString(),
        ),
      );
      return _result.data != null ? _result.data! : InreWardResponse();
    } on Exception catch (e) {
      Logger().debug(
        'internalRewardEventPage',
        error: e,
      );
    }
    return InreWardResponse();
  }

  /// 获取企业关注人数
  /// wzj 2021/11/23 14:37
  ///
  /// 参数：
  ///
  /// * [rootCode] 类型: [String], 必填 根节点编号
  ///
  /// 结果：
  ///
  /// * [int] - 如果为null则返回0
  ///
  Future<int> getCounts({required String code}) async {
    try {
      final _result = await ApiClient().getResult<Map<String, dynamic>>(
          path: LiveApiKeys.getCounts,
          query: <String, dynamic>{"merchantCode": code});
      if (_result.isDataValid && _result.data != null) {
        return _result.data!["count"] as int;
      }
    } on Exception catch (e) {
      Logger().debug(
        'getCounts',
        error: e,
      );
    }
    return 0;
  }

  /// 获取红包列表
  /// wzj 2021/11/29 9:48
  ///
  /// 参数：
  ///
  /// * [rootCode] 类型: [String], 必填 根节点编号
  ///
  /// 结果：
  ///
  /// * [GoodsSourceSquareData] - 如果为null则返回空的实体
  ///
  Future<List<GiftInfo>> getGiftList() async {
    try {
      final _result = await ApiClient()
          .getResult<List<GiftInfo>>(path: LiveApiKeys.giftList);
      if (_result.isDataValid && _result.data != null) {
        return _result.data!;
      }
    } on Exception catch (e) {
      Logger().debug(
        'getGiftList',
        error: e,
      );
    }
    return [];
  }
}
