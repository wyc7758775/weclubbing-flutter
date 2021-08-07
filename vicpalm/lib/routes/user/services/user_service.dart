import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_collection_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/browse_records_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/management_sas_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/merchant_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/my_collection_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/overview_user_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/tag_tree_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/user_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/repositories/user_repository.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_storage/weclubbing_storage.dart';

/// 数据层服务
mixin UserService {
  /// 用户接口实例
  final _userRepository = UserRepository();

  /// 登录用户详情
  UserInfoResponseData get userInfo => _userInfo.value;
  final _userInfo = (const ApiClientResult<UserInfoResponseData>()
              .dataFromCache(cacheKey: UserCacheKeys.userInfoCacheKey) ??
          UserInfoResponseData())
      .obs;

  /// 登录用户企业详情
  MerchantInfoResponseData get merchantInfo => _merchantInfo.value;
  final _merchantInfo = (const ApiClientResult<MerchantInfoResponseData>()
              .dataFromCache(cacheKey: UserCacheKeys.userInfoCacheKey) ??
          MerchantInfoResponseData())
      .obs;

  /// 获取登录用户信息
  Future<void> getUserInfo() async {
    if (userInfo.id != null) {
      // 从服务器获取最新登录用户信息
      getUserInfoById(userInfo.id!);
    }
  }

  /// 获取登录用户信息
  Future<UserInfoResponseData?> getUserInfoById(String userId) async {
    try {
      // 请求
      final _data = await _userRepository.getUserInfo(userId);
      // 有效判断
      if (_data.isDataValid && _data.data!.id != null) {
        // 更新
        _userInfo(_data.data);
        // 缓存
        _data.toCache(cacheKey: UserCacheKeys.userInfoCacheKey);
        // 获取企业数据
        getMerchantInfo();
        return _data.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getUserInfoById',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }

  /// 删除缓存登录用户信息
  void deleteCachedUserInfo() {
    _userInfo(UserInfoResponseData());
    UserCacheKeys.userInfoCacheKey.cacheKeyRemoveCache;
  }

  /// 获取登录用户企业信息
  Future<bool> getMerchantInfo() async {
    // 请求企业信息
    try {
      // 请求
      final _data = await _userRepository.getMerchantInfo();
      // 有效判断
      if (_data.isDataValid && _data.data!.id != null) {
        // 更新
        _merchantInfo(_data.data);
        // 缓存
        _data.toCache(cacheKey: UserCacheKeys.merchantInfoCacheKey);
        return true;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getMerchantInfo',
        error: error,
        stackTrace: stackTrace,
      );
    }
    // 删除当前缓存的企业信息
    deleteCachedMerchantInfo();
    return false;
  }

  /// 删除缓存登录用户信息
  void deleteCachedMerchantInfo() {
    _merchantInfo(MerchantInfoResponseData());
    UserCacheKeys.merchantInfoCacheKey.cacheKeyRemoveCache;
  }

  ///我的收藏
  //type不传查全部 企业：company，商品：event,资讯：article，动态：news
  Future<List<MyCollectionResponseList>> getCollection([
    String? type,
    String? keyword,
    String? pageIndex,
    String? pageLimit,
  ]) async {
    late List<MyCollectionResponseList> list;
    try {
      final _result = await _userRepository.getMyCollection(
          type, keyword, pageIndex, pageLimit);
      if (_result.data!.xList.isNotEmpty) {
        list = _result.data!.xList;
      } else {
        list = <MyCollectionResponseList>[];
      }
    } catch (e) {
      e.printError();
    }
    return list;
  }

  /// 添加收藏
  Future<bool> addCollection(
    String contentCode,
    CollectionType type,
  ) async {
    bool result = false;
    try {
      final _result = await _userRepository.addCollection(
        contentCode: contentCode,
        type: type == CollectionType.news
            ? "news"
            : type == CollectionType.event
                ? "event"
                : type == CollectionType.company
                    ? "company"
                    : type == CollectionType.article
                        ? "article"
                        : "",
      );
      if (_result.isDataValid) {
        DSToast.show(text: "添加成功");
        result = _result.data!;
      }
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
  Future<bool> cancelCollection(
    String contentCode,
    CollectionType type,
  ) async {
    bool result = false;
    try {
      final _result = await _userRepository.cancelCollection(
        contentCode: contentCode,
        type: type == CollectionType.news
            ? "news"
            : type == CollectionType.event
                ? "event"
                : type == CollectionType.company
                    ? "company"
                    : type == CollectionType.article
                        ? "article"
                        : "",
      );
      if (_result.isDataValid) {
        DSToast.show(text: "取消成功");
        result = _result.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'cancelCollection',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return result;
  }

  ///获取标签树 rootCode根节点编号
  //merchant所有类型都显示
  // 标杆商家
  // rootCode=benchmarkingMerchant
  // 货源广场
  // rootCode=productMerchant
  // mainStoreCode=总店编码
  // 企业招聘
  // rootCode=recruitMerchantTree
  // 合伙人招聘
  // rootCode=staffingMerchant
  // 浏览记录
  // productBrowsingHistory
  Future<TagTreeEntity> getTag(String rootCode) async {
    late TagTreeEntity data;
    try {
      if (userInfo.id != null) {
        final _result = await _userRepository.getTagTree(
            rootCode: rootCode, userId: userInfo.id!);
        data = _result.data!;
      }
    } catch (e) {
      e.printInfo();
    }
    return data;
  }

  ///获取用户浏览记录
  Future<BrowseRecordsResponseEntity> getUserBrowseRecord(
      String catalog, String pageIndex) async {
    late BrowseRecordsResponseEntity browse;
    try {
      if (userInfo.id != null) {
        final _result = await _userRepository.getBrowseRecordLists(
            userId: userInfo.id!,
            catalog: catalog,
            pageIndex: pageIndex,
            pageLimit: '10');
        if (_result.data != null) {
          browse = _result.data!;
        } else {
          browse = BrowseRecordsResponseEntity();
        }
      }
    } catch (e) {
      e.printInfo();
    }
    return browse;
  }

  ///清除用户浏览记录
  Future<bool> clearUserBrowseRecord() async {
    try {
      if (userInfo.id != null) {
        final _result = await _userRepository.clearBrowRecord(
            recordType: '0', userId: userInfo.id!);
        if (_result.result) {
          return true;
        }
      }
    } catch (e) {
      e.printError();
    }
    return false;
  }

  /// 获取雷达数据
  Future<OverviewUserResponseEntity?> getOverviewByMerchantCode(
      {String? userId}) async {
    try {
      final _result = await _userRepository.getOverview(
          merchantCode: userInfo.merchantCode ?? '', userId: userId);
      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (e) {
      e.printError();
    }
    return null;
  }

  /// 获取人员管理数据
  Future<ManagementSasReponseEntity?> getManagementSasByMerchantCode(
      {required String userId,
      String type = 'merchant',
      required String merchantCode}) async {
    try {
      final _result = await _userRepository.getManagementSas(
          merchantCode: merchantCode, userId: userInfo.id ?? '', type: type);
      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (e) {
      e.printError();
    }
    return null;
  }
}
