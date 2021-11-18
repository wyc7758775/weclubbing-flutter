import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/address_book_api.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/address_book/get_temporary_clerk_response_entity.dart';

/// 数据层服务
mixin TemporaryCardService {
  /// 获取临时名片列表
  ///
  /// * 参数
  ///
  /// * [userId] 类型: [String], 必填, 用户id
  /// * [index] 类型: [int], 必填, 第几页
  /// * [limit] 类型: [int], 必填, 分页偏移量
  /// * [orderBy] 类型: [String], 选填, 正序asc，倒序desc
  /// * [orderValue] 类型: [String], 选填, 按创建时间createdTime,按名字
  /// * [searchValue] 类型: [String], 选填, 搜索关键字,搜索名字或者号码，10个字以内
  ///
  /// * [loading] 类型: [bool], 选填, 是否显示loading
  Future<GetTemporaryClerkResponseData?> getTemporaryClerkList({
    required String userId,
    required int index,
    required int limit,
    String? orderBy,
    String? orderValue,
    String? searchValue,
    bool? loading,
  }) async {
    try {
      final _result =
          await ApiClient().getResult<GetTemporaryClerkResponseData>(
        path: AddressBookApi.getTemporaryClerkListUrl,
        showLoading: loading ?? false,
        query: <String, dynamic>{
          "userId": userId,
          "index": index,
          "limit": limit,
          "orderBy": orderBy,
          "orderValue": orderValue,
          "searchValue": searchValue,
        },
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getTemporaryClerkList',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 编辑临时名片的信息
  ///
  /// * 参数
  ///
  /// * [operatorUserId] 类型: [String], 必填, 当前操作人Id
  /// * [id] 类型: [String], 必填, 拍名片id
  /// * [name] 类型: [String], 必填, 姓名
  /// * [type] 类型: [String], 选填, 类别,拍名片传shooting
  /// * [phone] 类型: [String], 选填, 电话
  /// * [email] 类型: [String], 选填, 邮箱
  /// * [addr] 类型: [String], 选填, 地址
  /// * [company] 类型: [String], 选填, 公司
  /// * [headimg] 类型: [String], 选填, 头像
  /// * [position] 类型: [String], 选填, 职位
  /// * [qq] 类型: [String], 选填, QQ
  /// * [wx] 类型: [String], 选填, 微信
  ///
  /// * [loading] 类型: [bool], 选填, 是否显示loading
  ///
  Future<ApiClientResult<GetTemporaryClerkResponseDataList>?>
      updateTemporaryClerk({
    required String operatorUserId,
    required String id,
    required String name,
    String type = "shooting",
    String? phone,
    String? email,
    String? addr,
    String? company,
    String? headimg,
    String? position,
    String? qq,
    String? wx,
    bool? loading,
  }) async {
    try {
      final _result =
          await ApiClient().postResult<GetTemporaryClerkResponseDataList>(
        path: AddressBookApi.updateTemporaryClerkUrl,
        showLoading: loading ?? false,
        query: <String, dynamic>{
          "operatorUserId": operatorUserId,
          "id": id,
          "name": name,
          "type": type,
          "phone": phone,
          "email": email,
          "addr": addr,
          "company": company,
          "headimg": headimg,
          "position": position,
          "qq": qq,
          "wx": wx,
        },
      );

      return _result;
    } catch (error, stackTrace) {
      Logger().debug(
        'updateTemporaryClerk',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 生成新的名片
  ///
  /// * 参数
  ///
  /// * [operatorUserId] 类型: [String], 必填, 当前操作人Id
  /// * [operatorClerkMerchantCode] 类型: [String], 必填, 当前操作人名片的商家code
  /// * [type] 类型: [String], 必填, 类别,拍名片传shooting
  /// * [name] 类型: [String], 必填, 姓名
  /// * [headimg] 类型: [String], 必填, 头像
  ///
  /// * [phone] 类型: [String], 选填, 电话
  /// * [email] 类型: [String], 选填, 邮箱
  /// * [addr] 类型: [String], 选填, 地址
  /// * [company] 类型: [String], 选填, 公司
  /// * [position] 类型: [String], 选填, 职位
  /// * [wx] 类型: [String], 选填, 微信
  ///
  /// * [loading] 类型: [bool], 选填, 是否显示loading
  Future<ApiClientResult<GetTemporaryClerkResponseDataList>?>
      addTemporaryClerk({
    required String operatorUserId,
    required String operatorClerkMerchantCode,
    String type = "shooting",
    required String name,
    required String headimg,
    String? phone,
    String? email,
    String? addr,
    String? company,
    String? position,
    String? wx,
    bool? loading,
  }) async {
    try {
      final _result =
          await ApiClient().postResult<GetTemporaryClerkResponseDataList>(
        path: AddressBookApi.addTemporaryClerkUrl,
        showLoading: loading ?? false,
        query: <String, dynamic>{
          "operatorUserId": operatorUserId,
          "operatorClerkMerchantCode": operatorClerkMerchantCode,
          "type": type,
          "name": name,
          "headimg": headimg,
          "phone": phone,
          "email": email,
          "addr": addr,
          "company": company,
          "position": position,
          "wx": wx,
        },
      );

      return _result;

      // if (_result.isDataValid) {
      //   // return _result.data!;
      // }
    } catch (error, stackTrace) {
      Logger().debug(
        'addTemporaryClerk',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 删除名片
  ///
  /// * 参数
  ///
  /// * [operatorUserId] 类型: [String], 必填, 当前操作人Id
  /// * [ids] 类型: [String], 必填, 拍名片id
  ///
  /// * [loading] 类型: [bool], 选填, 是否显示loading
  Future<void> deleteTemporaryClerk({
    required String operatorUserId,
    required String ids,
    bool? loading,
  }) async {
    try {
      final _result = await ApiClient().postResult<Map>(
        path: AddressBookApi.deleteTemporaryClerkUrl,
        showLoading: loading ?? false,
        query: <String, dynamic>{
          "operatorUserId": operatorUserId,
          "ids	": ids,
        },
      );

      if (_result.isDataValid) {
        // return _result.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'deleteTemporaryClerk',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 校验手机号
  ///
  /// * 参数
  ///
  /// * [userId] 类型: [String], 必填, 用户id
  /// * [phone] 类型: [String], 必填, 用户手机号码
  ///
  /// * [loading] 类型: [bool], 选填, 是否显示loading
  Future<int?> checkHasPhone({
    required String userId,
    required String phone,
    bool? loading,
  }) async {
    try {
      final _result = await ApiClient().getResult<int>(
        path: AddressBookApi.checkHasPhoneUrl,
        showLoading: loading ?? false,
        query: <String, dynamic>{
          "userId": userId,
          "phone": phone,
        },
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'checkHasPhone',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }
}
