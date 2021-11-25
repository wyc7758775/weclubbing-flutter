import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/search_api.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/search/get_address_book_search_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/search/get_clerk_merchant_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/http_controller.dart';

/// 搜索数据层
mixin SearchService {
  /// 搜索名片(自己的和收藏的)与房间
  ///
  /// * 参数
  ///
  /// * [filter] 类型: [String], 必填, 搜索关键字
  /// * [type] 类型: [String], 必填, 类型(clerk:名片; situation:场合)
  ///
  /// * [loading] 类型: [bool], 选填, 是否显示loading
  Future<List<GetAddressBookSearchData>?> getAddressBookSearch({
    required String filter,
    required String type,
    bool? loading,
  }) async {
    try {
      final _result =
          await ApiClient().getResult<List<GetAddressBookSearchData>>(
        path: SearchApi.getAddressBookSearchUrl,
        showLoading: loading ?? false,
        query: <String, dynamic>{
          "filter": filter,
          "type": type,
        },
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getAddressBookSearch',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 获取名片的商家列表
  ///
  /// * 参数
  ///
  /// * [userId] 类型: [String], 必填, 用户Id
  /// * [index] 类型: [int], 必填, 第几页
  /// * [limit] 类型: [int], 必填, 分页偏移量
  /// * [searchValue] 类型: [String], 选填, 搜索关键字，企业名称
  ///
  /// * [showLoading] 类型: [bool], 选填, 是否显示loading
  Future<GetClerkMerchantData?> getClerkMerchant({
    required String userId,
    required int index,
    required int limit,
    String? searchValue,
    bool? showLoading,
  }) async {
    try {
      final _result = await ApiClient().getResult<GetClerkMerchantData>(
        path: SearchApi.getClerkMerchantUrl,
        showLoading: showLoading ?? false,
        query: <String, dynamic>{
          "userId": userId,
          "index": index,
          "limit": limit,
          "searchValue": searchValue,
        },
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getClerkMerchant',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 删除关联关系
  ///
  /// * 参数
  ///
  /// * [userId] 类型: [String], 必填, 当前操作人Id
  /// * [merchantCodes] 类型: [String], 必填, 选中的商家code数组，json.stringfiy()那种
  ///
  /// * [showLoading] 类型: [bool], 选填, 是否显示loading
  ///
  Future<bool> delMerchantClerk({
    required String userId,
    required String merchantCodes,
    bool? showLoading,
  }) async {
    try {
      final _result = await ApiClient().postResult<bool>(
        path: SearchApi.delMerchantClerkUrl,
        showErrorToast: true,
        showLoading: showLoading ?? false,
        query: <String, String>{
          "userId": userId,
          "merchantCodes": merchantCodes,
        },
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'delMerchantClerk',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return false;
  }

  /// 新增关联关系
  ///
  /// * 参数
  ///
  /// * [userId] 类型: [String], 必填, 当前操作人Id
  /// * [merchantCodes] 类型: [String], 必填, 商家code数组，json.stringfiy()那种
  /// * [type] 类型: [String], 必填, 类别,普通传common
  ///
  /// * [showLoading] 类型: [bool], 选填, 是否显示loading
  Future<bool> addMerchantClerk({
    required String userId,
    required String merchantCodes,
    required String type,
    bool? showLoading,
  }) async {
    try {
      final _result = await ApiClient().postResult<bool>(
        path: SearchApi.addMerchantClerkUrl,
        showErrorToast: true,
        showLoading: showLoading ?? false,
        query: <String, dynamic>{
          "userId": userId,
          "merchantCodes": merchantCodes,
          "type": type,
        },
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'addMerchantClerk',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return false;
  }
}
