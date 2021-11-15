import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/browsing_records_api.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/browsing_records/get_clerk_customer_List_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/browsing_records/get_min_brows_load_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/http_controller.dart';

/// create by 韦斌 on 2021/9/24 09:44
/// 说明: 浏览记录 service层
mixin BrowsingRecordsService {
  /// 获取我的掌胜社区列表-浏览
  /// * [index] 类型: String, 选填, 第几页
  /// * [limit] 类型: String, 选填, 每页多少条
  /// * [orderBy] 类型: String, 必填, 顺序asc, 倒序desc
  /// * [orderValue] 类型: String, 必填, 排序方式(time: 时间, name: 名称)
  /// * [tagCode] 类型: String, 选填, 标签编码
  /// * [searchValue] 类型: String, 选填, 搜索关键字
  /// * [loading] 类型: bool, 选填, 是否显示loading
  Future<List<GetMinBrowsLoadResponseData>?> getMinBrowsLoad({
    String? index,
    String? limit,
    required String orderBy,
    required String orderValue,
    String? tagCode,
    String? searchValue,
    bool? loading = false,
  }) async {
    try {
      final _result =
          await ApiClient().getResult<List<GetMinBrowsLoadResponseData>>(
        path: BrowsingRecordsApi.getMinBrowsLoad,
        showLoading: loading ?? false,
        query: <String, dynamic>{
          "index": index,
          "limit": limit,
          "orderBy": orderBy,
          "orderValue": orderValue,
          // "tagCode": orderValue,
          // "searchValue": orderValue,
        },
      );
      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getMinBrowsLoad',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;

    // final _result = await HttpControl().get<List<GetMinBrowsLoadResponseData>>(
    //   BrowsingRecordsApi.getMinBrowsLoad,
    //   data: {
    //     "index": index,
    //     "limit": limit,
    //     "orderBy": orderBy,
    //     "orderValue": orderValue,
    //     // "tagCode": orderValue,
    //     // "searchValue": orderValue,
    //   },
    //   loading: loading,
    // );
    //
    // if (_result != null) {
    //   return _result;
    // }
    //
    // return null;
  }

  /// 获取合伙人客户列表-访客
  /// * [merchantCode] 类型: String, 必填, 商家code
  /// * [index] 类型: String, 必填, 第几页
  /// * [limit] 类型: String, 必填, 分页偏移量
  /// * [orderBy] 类型: String, 必填, 正序asc，倒序desc
  /// * [orderValue] 类型: String, 必填, 按营业额amount，绑定时间time
  /// * [userId] 类型: String, 必填, 用户id，获取谁的用户就传谁的userId
  /// * [keyPoint] 类型: String, 选填, 是否是关注的、重点的用户，重点1，否则0
  /// * [startDate] 类型: String, 选填, 成为合伙人时间，long类型
  /// * [endDate] 类型: String, 选填, 成为合伙人时间，long类型
  /// * [searchValue] 类型: String, 选填, 搜索关键字,搜索名字或者号码，10个字以内
  /// * [loading] 类型: bool, 选填, 是否显示loading
  Future<GetClerkCustomerListData?> getClerkCustomerList({
    required String merchantCode,
    required String index,
    required String limit,
    required String orderBy,
    required String orderValue,
    required String userId,
    String? keyPoint,
    String? startDate,
    String? endDate,
    String? searchValue,
    bool? loading = false,
  }) async {
    try {
      final _result = await ApiClient().getResult<GetClerkCustomerListData>(
        path: BrowsingRecordsApi.getClerkCustomerList,
        showLoading: loading ?? false,
        query: <String, dynamic>{
          "merchantCode": merchantCode,
          "index": index,
          "limit": limit,
          "orderBy": orderBy,
          "orderValue": orderValue,
          "userId": userId,
          "keyPoint": keyPoint,
          "startDate": startDate,
          "endDate": endDate,
          "searchValue": searchValue,
        },
      );
      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getMinBrowsLoad',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;

    // final _result = await HttpControl().get<GetClerkCustomerListData>(
    //   BrowsingRecordsApi.getClerkCustomerList,
    //   data: {
    //     "merchantCode": merchantCode,
    //     "index": index,
    //     "limit": limit,
    //     "orderBy": orderBy,
    //     "orderValue": orderValue,
    //     "userId": userId,
    //     "keyPoint": keyPoint,
    //     "startDate": startDate,
    //     "endDate": endDate,
    //     "searchValue": searchValue,
    //   },
    //   loading: loading,
    // );
    //
    // if (_result != null) {
    //   return _result;
    // }
    //
    // return null;
  }
}
