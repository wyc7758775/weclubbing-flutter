import 'package:com_weclubbing_vicpalm/routes/card/constants/address_book_api.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/address_book/get_apply_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/address_book/get_clerk_book_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/address_book/get_tag_code_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/repositories/address_book_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/http_controller.dart';

/// create by 韦斌 on 2021/9/16 11:38
/// 说明: 通讯录数据层
mixin AddressBook {
  final _addressBookRepository = AddressBookRepository();

  /// 获取交换申请待审核列表
  /// * [index] 类型: String, 选填, 第几页
  /// * [limit] 类型: String, 选填, 每页多少条
  /// * [tagCode] 类型: String, 选填, 标签编码
  /// * [searchValue] 类型: String, 选填, 搜索关键字
  /// * [orderBy] 类型: String, 必填, 顺序asc,倒序desc
  /// * [orderValue] 类型: String, 必填, 排序方式(time: 时间, name: 名称)
  /// * [loading] 类型: bool, 选填, 是否显示loading
  Future<List<GetApplyListResponseData>> getApplyList({
    String? index,
    String? limit,
    String? tagCode,
    String? searchValue,
    required String orderBy,
    required String orderValue,
    bool? loading = false,
  }) async {
    // try {
    //   final _result = await _addressBookRepository.getApplyList(
    //     index: index,
    //     limit: limit,
    //     tagCode: tagCode,
    //     searchValue: searchValue,
    //     orderBy: orderBy,
    //     orderValue: orderValue,
    //   );
    //
    //   if (_result.isDataValid) {
    //     return _result.data!;
    //   }
    // } catch (error, stackTrace) {
    //   Logger().debug(
    //     'getApplyList',
    //     error: error,
    //     stackTrace: stackTrace,
    //   );
    // }

    final _result = await HttpControl().get<List<GetApplyListResponseData>>(
      AddressBookApi.getApplyList,
      data: {
        "index": index,
        "limit": limit,
        "tagCode": tagCode,
        "searchValue": searchValue,
        "orderBy": orderBy,
        "orderValue": orderValue,
      },
      loading: loading,
    );

    if (_result != null) {
      return _result;
    }

    return [];
  }

  /// 获取收藏夹,通讯录中的行业类别
  /// * [userId] 类型: String, 必填, 用户id
  /// * [loading] 类型: bool, 选填, 是否显示loading
  Future<List<GetTagCodeResponseData>> getTagCodeList({
    required String userId,
    bool? loading,
  }) async {
    // try {
    //   final _result = await _addressBookRepository.getTagCodeList(
    //     userId: userId,
    //   );
    //
    //   if (_result.isDataValid) {
    //     return _result.data!;
    //   }
    // } catch (error, stackTrace) {
    //   Logger().debug(
    //     'getCardLive',
    //     error: error,
    //     stackTrace: stackTrace,
    //   );
    // }

    final _result = await HttpControl().get<List<GetTagCodeResponseData>>(
      AddressBookApi.getTagCodeList,
      data: {
        "userId": userId,
      },
      loading: loading,
    );

    if (_result != null) {
      return _result;
    }

    return [];
  }

  /// 获取我的名片收藏列表
  /// * [index] 类型: String, 选填, 第几页
  /// * [limit] 类型: String, 选填, x条/页
  /// * [orderBy] 类型: String, 必填, 顺序asc,倒叙desc
  /// * [orderValue] 类型: String, 必填, 排序方式(time:时间; name:名称)
  /// * [tagCode] 类型: String, 选填, 标签编码
  /// * [searchValue] 类型: String, 选填, 搜索关键字
  /// * [loading] 类型: bool, 选填, 是否显示loading
  Future<List<GetClerkBookResponseData>> getClerkBookList({
    String? index,
    String? limit,
    required String orderBy,
    required String orderValue,
    String? tagCode,
    String? searchValue,
    bool? loading = false,
  }) async {
    // try {
    //   final _result = await _addressBookRepository.getCollectionList(
    //     skip: skip,
    //     limit: limit,
    //     orderBy: orderBy,
    //     orderByType: orderByType,
    //     lng: lng,
    //     lat: lat,
    //     tagCode: tagCode,
    //   );
    //
    //   if (_result.isDataValid) {
    //     return _result.data!;
    //   }
    // } catch (error, stackTrace) {
    //   Logger().debug(
    //     'getCollectionList',
    //     error: error,
    //     stackTrace: stackTrace,
    //   );
    // }

    final _result = await HttpControl().get<List<GetClerkBookResponseData>>(
      AddressBookApi.getClerkBook,
      data: {
        "index": index,
        "limit": limit,
        "orderBy": orderBy,
        "orderValue": orderValue,
        "tagCode": tagCode,
        "searchValue": searchValue,
      },
      loading: loading,
    );

    if (_result != null) {
      return _result;
    }

    return [];
  }
}
