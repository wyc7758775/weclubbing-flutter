import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/address_book/get_apply_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/address_book/get_collection_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/address_book/get_tag_code_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/repositories/address_book_repository.dart';

/// create by 韦斌 on 2021/9/16 11:38
/// 说明: 通讯录数据层
mixin AddressBook {
  final _addressBookRepository = AddressBookRepository();

  /// 获取交换申请待审核列表
  Future<List<GetApplyListResponseData>> getApplyList({
    String? index,
    String? limit,
    String? tagCode,
    String? searchValue,
    required String orderBy,
    required String orderValue,
  }) async {
    try {
      final _result = await _addressBookRepository.getApplyList(
        index: index,
        limit: limit,
        tagCode: tagCode,
        searchValue: searchValue,
        orderBy: orderBy,
        orderValue: orderValue,
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getApplyList',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return [];
  }

  /// 获取收藏夹,通讯录中的行业类别
  Future<List<GetTagCodeResponseData>> getTagCodeList({
    required String userId,
  }) async {
    try {
      final _result = await _addressBookRepository.getTagCodeList(
        userId: userId,
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getCardLive',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return [];
  }

  /// 获取我的名片收藏列表
  Future<List<GetCollectionListResponseData>> getCollectionList({
    String? skip,
    String? limit,
    required double lat,
    required double lng,
    required String orderBy,
    required String orderByType,
    required String tagCode,
  }) async {
    try {
      final _result = await _addressBookRepository.getCollectionList(
        skip: skip,
        limit: limit,
        orderBy: orderBy,
        orderByType: orderByType,
        lng: lng,
        lat: lat,
        tagCode: tagCode,
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getCollectionList',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return [];
  }
}
