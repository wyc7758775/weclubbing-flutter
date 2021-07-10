import 'dart:convert';

import 'package:weclubbing_storage/weclubbing_storage.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';

import 'package:com_weclubbing_vicpalm/routes/user/constants/cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/merchant_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/user_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/repositories/user_repository.dart';

/// 数据层服务
mixin UserService {
  /// 用户接口实例
  final _userRepository = UserRepository();

  /// 登录用户详情
  UserInfoResponseData get userInfo => _userInfo.value;
  final _userInfo = UserInfoResponseData().obs;

  /// 登录用户企业详情
  MerchantInfoResponseData get merchantInfo => _merchantInfo.value;
  final _merchantInfo = MerchantInfoResponseData().obs;

  /// 从缓存获取登录用户信息
  Future<void> getUserInfoFromCacheAndRemote() async {
    try {
      final jsonString =
          MMKVStorage().getString(UserCacheKeys.userInfoCacheKey);
      if (jsonString != null) {
        UserInfoResponseData _data;
        _data = UserInfoResponseData().fromJson(
          json.decode(jsonString) as Map<String, dynamic>,
        );
        // 更新
        _userInfo(_data);
        if (_data.id != null) {
          // 从服务器获取最新登录用户信息
          getUserInfoById(_data.id!);
        }
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getUserInfoFromCacheAndRemote',
        error: error,
        stackTrace: stackTrace,
      );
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
        cacheUserInfo(_data.data!);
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

  /// 缓存登录用户信息
  bool cacheUserInfo(UserInfoResponseData data) {
    try {
      return MMKVStorage().setString(
        UserCacheKeys.userInfoCacheKey,
        json.encode(data.toJson()),
      );
    } catch (error, stackTrace) {
      Logger().debug(
        'cacheUserInfo',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 删除缓存登录用户信息
  bool deleteCachedUserInfo() {
    try {
      _userInfo(UserInfoResponseData());
      MMKVStorage().removeValue(UserCacheKeys.userInfoCacheKey);
      return true;
    } catch (error, stackTrace) {
      Logger().debug(
        'deleteCachedUserInfo',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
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
        cacheMerchantInfo(_data.data!);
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

  /// 缓存登录用户信息
  bool cacheMerchantInfo(MerchantInfoResponseData data) {
    try {
      return MMKVStorage().setString(
        UserCacheKeys.merchantInfoCacheKey,
        json.encode(data.toJson()),
      );
    } catch (error, stackTrace) {
      Logger().debug(
        'cacheMerchantInfo',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 删除缓存登录用户信息
  bool deleteCachedMerchantInfo() {
    try {
      _merchantInfo(MerchantInfoResponseData());
      MMKVStorage().removeValue(UserCacheKeys.merchantInfoCacheKey);
      return true;
    } catch (error, stackTrace) {
      Logger().debug(
        'deleteCachedMerchantInfo',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }
}
