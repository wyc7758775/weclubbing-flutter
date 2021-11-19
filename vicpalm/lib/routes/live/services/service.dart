import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/post_Create_Chatroom_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_prepare_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_products_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:get/get_utils/src/extensions/dynamic_extensions.dart';
import 'dart:convert' as convert;

/// 数据层服务
mixin LiveService {
  /// 创建聊天室
  /// name 企业昵称 description描述 maxusers最大人数（默认5000） merchantCode商家code
  Future<PostCreateChatroomEntity?> postRequestCreateChatroom(
    String name,
    String description,
    int maxusers,
    String merchantCode,
  ) async {
    try {
      var objson = {
        "name": name,
        "description": description,
        'maxusers': maxusers,
        'merchantCode': merchantCode
      };
      String jsonString = convert.jsonEncode(objson);
      final _result = await ApiClient().postResult<PostCreateChatroomEntity>(
          path: LiveApiKeys.postCreateChatroom,
          query: <String, dynamic>{
            'json': jsonString,
          });
      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      error.printError();
      Logger().debug(
        'createChatroom,',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }

  /// 获取推流地址
  /// chatroomId 聊天室ID
  Future<String?> getRequestPushUrl(
    String chatroomId,
  ) async {
    try {
      final _result = await ApiClient().getResult<String>(
          path: LiveApiKeys.getPushUrl,
          query: <String, dynamic>{
            'chatroomId': chatroomId,
          });
      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      error.printError();
      Logger().debug(
        'getPushUrl,',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }

  /// 主播端预播管理
  /// index当前页 limit页条数 chatroomId 聊天室ID
  Future<Map<String, dynamic>?> getRecordingPrecast(
    int index,
    int limit,
    String chatroomId,
  ) async {
    // final List<LivePushPrepareEntity> groupList = [];
    try {
      final _result = await ApiClient().getResult<Map<String, dynamic>>(
          path: LiveApiKeys.getRecordingPrecast,
          query: <String, dynamic>{
            'index': index,
            'limit': limit,
            'chatroomId': chatroomId,
          });
      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      error.printError();
      Logger().debug(
        'getRecordingPrecast,',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }

  /// 修改直播间图片与标题
  /// description 直播间标题 bgUrl 直播间图片 chatroomId 聊天室ID
  Future<String> postUpdateChatroomInfo(
    String description,
    String bgUrl,
    String chatroomId,
  ) async {
    try {
      final _result = await ApiClient().postResult<String>(
          path: LiveApiKeys.postUpdateChatroomInfo,
          query: <String, dynamic>{
            'description': description,
            'bgUrl': bgUrl,
            'chatroomId': chatroomId,
          });
      if (_result.isDataValid) {
        return 'successful';
      }
    } catch (error, stackTrace) {
      error.printError();
      Logger().debug(
        'postUpdateChatroomInfo',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return 'failure';
  }

  /// 主播端商品页面
  /// 1、pageIndex当前页 2、pageLimit页条数 3、storeCode 商家code 4、categoryCode分类code
  /// 5、excludedProductTypeCodes 隐藏虚拟物品(ios上线用) 6、hidden是否隐藏(ios上线用)
  Future<LivePushProductsEntity?> getInrewardPage(
      {required int pageIndex,
      required int pageLimit,
      required String storeCode,
      String? categoryCode,
      String? excludedProductTypeCodes,
      int? hidden}) async {
    try {
      final _result = await ApiClient().getResult<LivePushProductsEntity>(
          path: LiveApiKeys.getInrewardPage,
          query: <String, dynamic>{
            'pageIndex': pageIndex,
            'pageLimit': pageLimit,
            'storeCode': storeCode,
            'categoryCode': categoryCode,
            'excludedProductTypeCodes': excludedProductTypeCodes,
            'hidden': hidden
          });
      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      error.printError();
      Logger().debug(
        'getInrewardPage,',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }

  /// 获取企业已发布商品类型
  /// wzj 2021/10/25 16:39
  ///
  /// 参数：
  ///
  /// * [merchantCode] 类型: [String], 必填 商家code   hidden
  ///
  /// 结果：
  ///
  /// * [ApiClientResult<List<CompanyInfoConfig>>] - 如果为null则返回空的实体
  ///
  Future<ApiClientResult<CompanyGoodsType>?> getCompanyGoodsTypeList(
      {required String merchantCode}) async {
    var map = <String, dynamic>{
      'storeCode': merchantCode,
      'countEvent': 0,
      'excludeEmpty': 1,
      'statuses': json.encode([1]),
      'productStatuses': json.encode([1]),
      'typeCodes': json.encode(['inreward']),
    };
    try {
      final _result = await ApiClient().getResult<CompanyGoodsType>(
          path: LiveApiKeys.getEventTypeList, query: map);

      if (_result.isDataValid) {
        return _result;
      }
    } on Exception catch (e) {
      Logger().debug('getEventTypeList', error: e);
    }
  }
}
