import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_order_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_partner_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_product_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/my_card_api.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/daily_poster/daily_poster_detail_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/daily_poster/daily_poster_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/daily_poster/wechat_appId_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_mall_goods_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/my_card/business_card_exchange_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/my_card/business_card_menu_name_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/my_card/business_card_sign_latest_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/my_card/business_card_sign_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/my_card/business_merchants_bind_clerk_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/my_card/business_sort_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/my_card/temp_clerk_aliyun_entity.dart';

import 'dart:io';

import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_news_entity.dart';

/// 数据层服务
mixin BusinessCardService {
  /// 查看当前名片的收藏情况
  /// @clerkId: 当前名片ID
  Future<bool> checkFollow({
    required String clerkId,
  }) async {
    try {
      final result = await ApiClient().getResult<bool>(
        path: MyCardApi.getStatusInCheckFollow,
        query: <String, String>{
          'clerkId': clerkId,
        },
      );
      if (result != null) {
        return result as bool;
      }
    } catch (e) {
      Logger().debug(e);
    }
    return false;
  }

  /// 收藏
  /// @clerkId: 当前名片id
  /// @merchantCode: 当前名片merchantCode
  /// @userId: 当前登录用户userId
  Future<bool> addFollowStatus(
      {required String clerkId,
      required String merchantCode,
      required String userId}) async {
    try {
      final result = await ApiClient().postResult<bool>(
        path: MyCardApi.addFollowStatus,
        query: <String, String>{
          'userId': userId,
          'merchantCode': merchantCode,
          'clerkId': clerkId
        },
      );

      if (result != null) {
        return result as bool; // 这样写会死的。但是对实体好麻烦。swager上面没有显示返回值，坑
      }
    } catch (e) {
      Logger().debug(e);
    }
    return false;
  }

  /// 取消收藏
  /// @clerkId: 当前名片id
  Future<bool> deleteFollowStatus({
    required String clerkId,
  }) async {
    try {
      final clerkIds = json.encode([clerkId]);
      final result = await ApiClient().postResult<bool>(
        path: MyCardApi.deleteFollowStatus,
        query: <String, String>{
          'clerkIds': clerkIds,
        },
      );

      if (result != null) {
        return result as bool;
      }
    } catch (e) {
      Logger().debug(e);
    }
    return false;
  }

  /// 获取名片商城
  /// @storeCode: 名片详情对应的企业的code
  /// @sortType: 在这里固定'customize' 寓意不明
  /// @sortOrder: 排序，default = 'asc'
  /// @categoryCode: 商品种类Code
  /// @excludedProductTypeCodes: 要屏蔽的商品类型，和hidden一起使用
  /// @hidden: 是否隐藏你要隐藏的商品，和excludedProductTypeCodes一起使用
  Future<List<GetCardMallGoodsListResponseDataList>> getPrivateProducts({
    required int pageIndex,
    required String storeCode,
    String sortType = 'customize',
    String sortOrder = 'asc',
    String? categoryCode,
    String? keyword,
  }) async {
    try {
      int? hidden;
      String? excludedProductTypeCodes;
      // 并非不用，只是还要获取一个地方的判断才行
      if (Platform.isIOS && false) {
        hidden = 1;
        excludedProductTypeCodes = json.encode(['virtual']);
      }
      final result =
          await ApiClient().getResult<GetCardMallGoodsListResponseData>(
        path: MyCardApi.getFasteventInrewardPage,
        query: <String, dynamic>{
          'pageIndex': pageIndex,
          'pageLimit': 20,
          'storeCode': storeCode,
          'sortOrder ': 'asc',
          'categoryCode': categoryCode,
          'hidden': hidden,
          'excludedProductTypeCodes': excludedProductTypeCodes,
          'keyword': keyword ?? ''
        },
      );
      if (result.data != null &&
          result.data!.xList != null &&
          result.data!.xList!.isNotEmpty) {
        return result.data!.xList!;
      }
    } catch (error) {
      Logger().debug(
        'getOrderList',
        error: error,
      );
    }
    return [];
  }

  /// 获取名片详情菜单的自定义名称
  /// @merchantCode: 名片详情商家code
  /// @type: 'clerknewName' / 'clerkProductName'
  /// @code: 'clerk.product.name' / 'clerk.news.name'
  Future<BusinessCardMenuNameEntity?> getMenuName(
      {required String merchantCode,
      required String type,
      required String code}) async {
    try {
      final result = await ApiClient().getResult<BusinessCardMenuNameEntity>(
        path: MyCardApi.getMenuName,
        query: <String, String>{
          'merchantCode': merchantCode,
          'type': type,
          'code': code
        },
      );

      if (result.data != null) {
        return result.data!;
      }
    } catch (error) {
      Logger().debug(
        'getOrderList',
        error: error,
      );
    }
  }

  /// 获取菜单的先后顺序
  /// @type: 'merchantIndexCard'
  /// @code: 'merchant.index.card'
  Future<List<BusinessSortResponseEntity>?> getMenuSort(
      {required String merchantCode, String? type, String? code}) async {
    try {
      final result = await ApiClient()
          .getResult<List<BusinessSortResponseEntity>>(
              path: MyCardApi.getMenuSort,
              query: <String, dynamic>{
                'merchantCode': merchantCode,
                'type': type,
                'code': code
              },
              showLoading: false);

      if (result.data != null) {
        return result.data!;
      }
    } catch (error) {
      Logger().debug(
        'getOrderList',
        error: error,
      );
    }
  }

  /// 获取名片详情中的动态
  /// @merchantCode: 名片详情的企业CODE
  /// @skip: 唉
  /// @type: 动态的类型
  /// @limit: 10,
  /// @includePlatform: false,
  /// @setMerchant: true,
  /// @cache: false,
  /// @clerk: 1,
  /// @scope: 'clerk',
  /// @hidden: 1,
  Future<List<CompanyNewsList>?> getNewsList(
      {required String merchantCode, required int index, String? type}) async {
    try {
      final result = await ApiClient().getResult<List<CompanyNewsList>>(
          path: MyCardApi.getNewsList,
          query: <String, dynamic>{
            'merchantCode': merchantCode,
            'skip': (index - 1) * 10,
            'limit': 10,
            'type': type,
            'includePlatform': false,
            'setMerchant': true,
            'cache': false,
            'scope': 'clerk',
            'hidden': 1,
          },
          showLoading: false);

      if (result.data != null) {
        return result.data;
      }
    } catch (error) {
      Logger().debug(
        'getOrderList',
        error: error,
      );
    }
  }

  /// 是否置顶名片
  /// @id: 动态id
  Future<bool?> topNewsInClerk({required String id}) async {
    try {
      final result = await ApiClient().postResult<bool>(
        path: MyCardApi.updateNewsStatusByTopSort,
        query: <String, String>{
          'id': id,
        },
        showLoading: true,
      );

      if (result.data != null) {
        return result.data;
      }
    } catch (error) {
      Logger().debug(
        'getOrderList',
        error: error,
      );
    }
  }

  /// 是否展示动态到名片中
  /// @id: 动态id
  Future<bool?> isShowNewsInClerk({required String id}) async {
    try {
      final result = await ApiClient().postResult<bool>(
        path: MyCardApi.updateNewsStatusByShow,
        query: <String, String>{
          'id': id,
        },
        showLoading: true,
      );

      if (result.data != null) {
        return result.data!;
      }
    } catch (error) {
      Logger().debug(
        'getOrderList',
        error: error,
      );
    }
  }

  /// 获取旗下精英人数
  /// @merchantCode：名片上面的merchantCode
  /// @userId: 名片上面的userId
  /// @countType: 计算方式，如果是按照角色来计算就传role
  Future<int?> countByParentUserIdAndCode({
    required String merchantCode,
    required String userId,
  }) async {
    try {
      final result = await ApiClient().getResult<int?>(
          path: MyCardApi.countByParentUserIdAndCode,
          query: <String, String>{
            'merchantCode': merchantCode,
            'userId': userId,
            'countType': 'role'
          });
      if (result.data != null) {
        return result.data!;
      }
    } catch (error) {
      Logger().debug(
        'getOrderList',
        error: error,
      );
    }
  }

  /// 获取最新的名片模版
  /// @clerkId: 名片id
  Future<BusinessCardSignLatestEntity?> getLastSignContext({
    required String clerkId,
  }) async {
    try {
      final _result = await ApiClient().getResult<BusinessCardSignLatestEntity>(
        path: MyCardApi.signContextLatest,
        query: <String, String>{
          'clerkId': clerkId,
        },
      );
      if (_result.data != null) {
        return _result.data!;
      }
    } catch (error) {
      Logger().debug(
        'getLastSignContext',
        error: error,
      );
    }
  }

  /// 获取名片模版列表
  ///
  Future<List<BusinessCardSignListList>?> getSignContextList({
    required String clerkId,
    String type = 'public',
  }) async {
    try {
      final _result = await ApiClient().getResult<BusinessCardSignListEntity>(
        path: MyCardApi.signContextList,
        query: <String, String>{
          'clerkId': clerkId,
          'type': type,
        },
      );

      if (_result.data != null &&
          _result.data!.xList != null &&
          _result.data!.xList!.isNotEmpty) {
        return _result.data!.xList!;
      }
    } catch (error) {
      Logger().debug(
        'getLastSignContext',
        error: error,
      );
    }
  }

  /// 添加新的名片模版
  /// @content: 模版内容
  /// @clerkId: 当前名片的ID
  Future<String?> addSignContext({
    required String content,
    required String clerkId,
  }) async {
    try {
      final _result = await ApiClient().postResult<String>(
        path: MyCardApi.signAdd,
        query: <String, String>{
          "content": content,
          "clerkId": clerkId,
          "title": content,
          "type": "public",
        },
        showLoading: true,
      );
      if (_result.data != null) {
        return _result.data!;
      }
    } catch (error) {
      Logger().debug(
        'addSignContext',
        error: error,
      );
    }
  }

  /// 删除名片
  Future<String?> deleteSignContext({required String id}) async {
    try {
      final _result = await ApiClient().postResult<String>(
        path: MyCardApi.signDelete,
        query: <String, String>{
          "id": id,
        },
        showLoading: true,
      );
      if (_result.data != null) {
        return _result.data!;
      }
    } catch (error) {
      Logger().debug(
        'addSignContext',
        error: error,
      );
    }
  }

  /// 更新最新的使用模版
  Future<String?> updateLatestSignContext({
    required String id,
    required String clerkId,
  }) async {
    try {
      final _result = await ApiClient().postResult<String>(
        path: MyCardApi.saveSign,
        query: <String, String>{
          "id": id,
          "clerkId": clerkId,
        },
        showLoading: true,
      );
      return _result.data;
    } catch (error) {
      Logger().debug(
        'updateLatestSignContext',
        error: error,
      );
    }
  }

  /// 获取当月的每日海报模版
  Future<List<DailyPosterListEntity>?> getDailyPoster() async {
    try {
      final _result = await ApiClient().getResult<List<DailyPosterListEntity>>(
        path: MyCardApi.getDailyPosterList,
        showLoading: true,
      );

      if (_result.data != null && _result.data!.isNotEmpty) {
        return _result.data!;
      }
    } catch (error) {
      Logger().debug(
        'updateLatestSignContext',
        error: error,
      );
    }
  }

  /// 获取当前企业的小程序的AppId
  /// @key: 'merchantCode' 类型
  /// @value: 更新上面类型，填写code
  /// @type: 'wxml'
  Future<WechatAppIdEntity?> getWechatAppId({
    required String key,
    required String value,
    required String type,
  }) async {
    try {
      final _result = await ApiClient().getResult<WechatAppIdEntity>(
        path: MyCardApi.getWechatAppId,
        query: <String, String>{
          "key": key,
          "value": value,
          "type": type,
        },
      );

      if (_result.data != null) {
        return _result.data!;
      }
    } catch (error) {
      Logger().debug(
        'getWechatAppId',
        error: error,
      );
    }
  }

  /// 获取每日海报详情
  /// @code: 海报上面的code
  /// @userId: 当前登陆的userId
  /// @merchantCode: 当前进来查看的名片上面的企业code
  /// @page: 小程序2.0 中转页
  /// @appId: 如果该企业有自己的小程序就用这个， 不然就使用我们公司的小程序
  /// @workId: 当前名片id
  /// @key: 如果存在企业自己的小程序就 'merchantHome', 否则 'businessCardDetail'
  Future<DailyPosterDetailEntity?> getDailyPosterDetail({
    required String code,
    required String userId,
    required String merchantCode,
    required String page,
    required String appId,
    required String workId,
    required String key,
  }) async {
    try {
      final _result = await ApiClient().getResult<DailyPosterDetailEntity>(
        path: MyCardApi.dailyPosterDetail,
        query: <String, String>{
          "code": code,
          "userId": userId,
          "merchantCode": merchantCode,
          "page": page,
          "appId": appId,
          "workId": workId,
          "key": key,
        },
      );

      if (_result.data != null) {
        return _result.data!;
      }
    } catch (error) {
      Logger().debug(
        'getDailyPosterDetail',
        error: error,
      );
    }
  }

  /// 获取关联企业列表数据
  /// @merchantCode: 名片详情上面的企业code
  /// @userId: 当前登陆的userId
  Future<List<BusinessMerchantsBindClerkList>?> getMerchantBindClerkList({
    required String merchantCode,
    required String userId,
  }) async {
    try {
      final _result =
          await ApiClient().getResult<BusinessMerchantsBindClerkEntity>(
        path: MyCardApi.getMerchantListBindClerk,
        query: <String, String>{
          'merchantCode': merchantCode,
          'userId': userId,
        },
      );
      if (_result.data != null && _result.data!.xList != null) {
        return _result.data!.xList!;
      }
    } catch (error) {
      Logger().debug(
        'getMerchantBindClerkList',
        error: error,
      );
    }
  }

  /// 获取解析的零食名片数据
  /// @url: 图片url 可选
  /// @image: 图片base64 可选 ，和图片url二选一
  Future<List<TempClerkAliyunCardsinfo>?> getFilterClerkInfoByAliyun({
    required String url,
  }) async {
    try {
      final _result = await ApiClient().postResult<TempClerkAliyunEntity>(
        path: MyCardApi.aliyunBusinessCard,
        query: <String, String>{
          'url': url,
        },
      );
      if (_result.data != null && _result.data!.cardsinfo != null) {
        return _result.data!.cardsinfo;
      }
    } catch (error) {
      Logger().debug(
        'getFilterClerkInfoByAliyun',
        error: error,
      );
    }
  }

  /// 获取自己的名片列表
  /// @status: 当前获取名片的状态
  Future<List<BusinessCardExchangeListEntity>?> getClerkListByMine({
    int index = 1,
    int limit = 200,
    String status = '1',
  }) async {
    try {
      final _result =
          await ApiClient().getResult<List<BusinessCardExchangeListEntity>>(
        path: MyCardApi.getClerkListByMine,
        query: <String, dynamic>{
          'status': status,
          'index': index,
          'limit': limit,
        },
      );
      if (_result.data != null) {
        return _result.data!;
      }
    } catch (error) {
      Logger().debug(
        'getMerchantBindClerkList',
        error: error,
      );
    }
  }

  /// 交换名片
  /// @hisMerchantCode: 当前名片的企业code
  /// @hisClerkId: 当前名片的id
  /// @hisUserId: 当面名片userId
  /// @clerkId: 自己的名片id
  /// @merchantCode: 自己的名片企业code
  /// @userId: 自己名片的userId
  Future<String?> updateExchangeClerkApply({
    required String hisMerchantCode,
    required String hisClerkId,
    required String hisUserId,
    required String clerkId,
    required String merchantCode,
    required String userId,
  }) async {
    try {
      final _result = await ApiClient().postResult<String>(
        path: MyCardApi.updateExchangeClerkApply,
        query: <String, String>{
          'hisMerchantCode': hisMerchantCode,
          'hisClerkId': hisClerkId,
          'hisUserId': hisUserId,
          'clerkId': clerkId,
          'merchantCode': merchantCode,
          'userId': userId,
        },
        showLoading: true,
      );
      if (_result.data != null) {
        return _result.data!;
      }
    } catch (error) {
      Logger().debug(
        'updateExchangeClerkApply ',
        error: error,
      );
    }
  }

  /// 获取合伙人销售数据
  /// @storeCode: 企业code
  /// @userCode: 用户信息code
  Future<BusinessTeamPartnerInfoEntity?> getPartnerInfo({
    required String storeCode,
    required String userCode,
  }) async {
    try {
      final _result =
          await ApiClient().getResult<BusinessTeamPartnerInfoEntity>(
        path: MyCardApi.getPartnerInfo,
        query: <String, String>{
          'userCode': userCode,
          'storeCode': storeCode,
        },
        showLoading: true,
      );
      if (_result.data != null) {
        return _result.data!;
      }
    } catch (error) {
      Logger().debug(
        'getPartnerInfo',
        error: error,
      );
    }
  }

  /// 我的团队 获取合伙人关联的商品
  Future<List<BusinessTeamProductListList>?> getProductListBySelfTeam({
    required String storeCode,
    required String userCode,
    int pageIndex = 1,
    int pageLimit = 20,
  }) async {
    try {
      final _result =
          await ApiClient().getResult<BusinessTeamProductListEntity>(
        path: MyCardApi.getProductListBySelfTeam,
        query: <String, dynamic>{
          'userCode': userCode,
          'storeCode': storeCode,
          'pageIndex': pageIndex,
          'pageLimit': pageLimit,
        },
      );
      if (_result.data != null &&
          _result.data!.xList != null &&
          _result.data!.xList!.isNotEmpty) {
        return _result.data!.xList!;
      }
    } catch (error) {
      Logger().debug(
        'getProductListBySelfTeam',
        error: error,
      );
    }
  }

  /// 我的团队 获取合伙人关联的销售订单
  /// @storeCode： 企业code
  /// @userCode： 当前登陆获取的userCode
  /// @isFinish: 订单状态， 1 -> 已完成 0 -> 进行中
  Future<List<BusinessTeamOrderListList>?> getSellListBySelfTeam({
    required String storeCode,
    required String userCode,
    required int pageIndex,
    required int pageLimit,
    String isFinish = '1',
  }) async {
    try {
      final _result = await ApiClient().getResult<BusinessTeamOrderListEntity>(
        path: MyCardApi.getSellListBySelfTeam,
        query: <String, dynamic>{
          'userCode': userCode,
          'storeCode': storeCode,
          'pageIndex': pageIndex,
          'pageLimit': pageLimit,
          'isFinish': isFinish,
        },
      );
      if (_result.data != null &&
          _result.data!.xList != null &&
          _result.data!.xList!.isNotEmpty) {
        return _result.data!.xList!;
      }
    } catch (error) {
      Logger().debug(
        'getSellListBySelfTeam',
        error: error,
      );
    }
  }

  /// 是否允许合伙人互看名片
  /// * [value] 类型: [int], 1=允许，0=不允许
  Future<bool> postMerchantEditItem({
    required int value,
  }) async {
    try {
      final result = await ApiClient().postResult<bool>(
        path: MyCardApi.postMerchantEditItem,
        query: <String, dynamic>{
          'value': value,
          'item': 'lookEachOther',
        },
      );

      if (result.result) {
        return result.result;
      }
    } catch (e) {
      Logger().debug(e);
    }
    return false;
  }

  /// 设置是否允许不通过审核
  /// * [merchantCode] 类型: [String], 商家code
  /// * [value] 类型: [int], 1=允许，0=不允许
  Future<bool> postMerchantConfig({
    required String merchantCode,
    required int value,
  }) async {
    try {
      final result = await ApiClient().postResult<bool>(
        path: MyCardApi.postMerchantConfigValueSet,
        query: <String, dynamic>{
          'merchantCode': merchantCode,
          'value': value,
          'type': 'applyClerkAudit',
          'code': 'apply.clerk.audit',
        },
      );

      if (result.result) {
        return result.result;
      }
    } catch (e) {
      Logger().debug(e);
    }
    return false;
  }

  /// 是否允许合伙人修改职位名称
  /// * [merchantCode] 类型: [String], 商家code
  /// * [value] 类型: [int], 1=允许，0=不允许
  Future<bool> postMerchantConfigValueSet({
    required String merchantCode,
    required int value,
  }) async {
    try {
      final result = await ApiClient().postResult<bool>(
        path: MyCardApi.postMerchantConfigValueSet,
        query: <String, dynamic>{
          'merchantCode': merchantCode,
          'value': value,
          'type': 'clerk',
          'code': 'clerk.position.edit',
        },
      );

      if (result.result) {
        return result.result;
      }
    } catch (e) {
      Logger().debug(e);
    }
    return false;
  }
}
