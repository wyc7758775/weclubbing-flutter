import 'dart:convert';

import 'package:weclubbing_storage/weclubbing_storage.dart';

import 'package:com_weclubbing_vicpalm/commons/dc/dc.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:com_weclubbing_vicpalm/routes/user/constants/cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/user_info_request_model.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/user_info_response_model.dart';
import 'package:com_weclubbing_vicpalm/routes/user/repositories/user_repository.dart';

/// 控制器
class UserController extends GetxController {
  /// 构造
  UserController();

  /// 用户接口实例
  final _userRepository = UserRepository();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化
  Future<void> init() async {
    getUserInfoFromCacheAndRemote();
  }

  /// 登录用户详情
  final userInfo = UserInfoModel().obs;

  /// 从缓存获取登录用户信息
  Future<void> getUserInfoFromCacheAndRemote() async {
    try {
      final jsonString =
          MMKVStorage().getString(UserCacheKeys.userInfoCacheKey);
      if (jsonString != null) {
        UserInfoResponseModel _data;
        _data = UserInfoResponseModel.fromJson(
          json.decode(jsonString) as Map<String, dynamic>,
        );
        if (_data.data != null) {
          /// 更新
          userInfo(_data.data);

          /// 从服务器获取最新登录用户信息
          getUserInfoById(UserInfoRequestModel(_data.data!.id));
        }
      }
    } on Exception {
      ///
    }
  }

  /// 获取登录用户信息
  Future<DC<Exception, UserInfoModel>> getUserInfoById(
      UserInfoRequestModel params) async {
    if (params.userId == null) {
      /// 错误
      return DC.error(Exception('getUserInfo userId error'));
    }

    UserInfoResponseModel? _data;

    try {
      /// 请求
      _data = await _userRepository.getUserInfo(params.userId!);
    } catch (e) {
      ///
    }

    // / 有效判断
    if (_data != null && _data.result! && _data.data != null) {
      /// 更新
      userInfo(_data.data);

      /// 缓存
      cacheUserInfo(_data);

      /// 返回
      return DC.data(_data.data!);
    }

    /// 错误
    return DC.error(Exception(
        // _data.message
        ));
  }

  /// 缓存登录用户信息
  Future<bool> cacheUserInfo(UserInfoResponseModel data) async {
    try {
      return MMKVStorage().setString(
        UserCacheKeys.userInfoCacheKey,
        json.encode(data.toJson()),
      );
    } on Exception {
      ///
    }
    return false;
  }

  /// 删除缓存登录用户信息
  Future<bool> deleteCachedUserInfo() async {
    /// 更新
    userInfo(UserInfoModel());

    /// 删除
    try {
      /// 删除缓存
      MMKVStorage().removeValue(UserCacheKeys.userInfoCacheKey);
      return true;
    } on Exception {
      ///
    }
    return false;
  }
}
