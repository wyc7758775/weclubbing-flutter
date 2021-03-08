import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'package:weclubbing/commons/dc/dc.dart';
import 'package:weclubbing/commons/exceptions/exceptions.dart';
import 'package:weclubbing/commons/get_x/get_x.dart';

import 'package:weclubbing/routes/user/constants/cache_keys.dart';
import 'package:weclubbing/routes/user/models/user_info_request_model.dart';
import 'package:weclubbing/routes/user/models/user_info_response_model.dart';
import 'package:weclubbing/routes/user/repositories/user_repository.dart';

/// 控制器
class UserController extends GetxController {
  /// 用户接口实例
  final UserRepository _userRepository;

  /// 本地缓存实例
  final SharedPreferences _sp;

  /// 初始化
  UserController(this._userRepository, this._sp);

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化
  Future<void> init() async {
    getUserInfoFromCache();
  }

  /// 登录用户详情
  final userInfo = UserInfoModel().obs;

  /// 获取登录用户信息
  Future<DC<Exception, UserInfoModel>> getUserInfo(
      UserInfoRequestModel params) async {
    if (params.userId == null) {
      /// 错误
      return DC.error(Exception('userId error'));
    }

    /// 请求
    final _data = await _userRepository.getUserInfo(params.userId!);

    /// 有效判断
    if (_data.result! && _data.data != null) {
      /// 更新
      userInfo(_data.data);

      /// 缓存
      cacheUserInfo(_data);

      /// 返回
      return DC.data(_data.data!);
    }

    /// 错误
    return DC.error(Exception(_data.message));
  }

  /// 从缓存获取登录用户信息
  Future<DC<Exception, UserInfoModel>> getUserInfoFromCache() async {
    try {
      final jsonString = _sp.getString(UserCacheKeys.userInfoCacheKey);
      if (jsonString != null) {
        UserInfoResponseModel _data;
        _data = UserInfoResponseModel.fromJson(
          json.decode(jsonString) as Map<String, dynamic>,
        );
        if (_data.data != null) {
          /// 更新
          userInfo(_data.data);
          return DC.data(_data.data!);
        }
      }
      return DC.error(CacheException());
    } on Exception {
      return DC.error(CacheException());
    }
  }

  /// 缓存登录用户信息
  Future<bool> cacheUserInfo(UserInfoResponseModel data) async {
    try {
      return await _sp.setString(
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
      return await _sp.remove(UserCacheKeys.userInfoCacheKey);
    } on Exception {
      ///
    }
    return false;
  }
}
