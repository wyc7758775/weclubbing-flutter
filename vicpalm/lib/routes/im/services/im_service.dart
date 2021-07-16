import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/im/constants/cache_keys.dart';

import 'package:com_weclubbing_vicpalm/routes/im/models/get_im_auth_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/get_self_im_info_entity.dart';

import 'package:com_weclubbing_vicpalm/routes/im/repositories/im_repository.dart';

import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

/// 数据层服务
mixin IMService {
  final _userController = Get.find<UserController>();

  final _imRepository = IMRepository();

  /// 登陆 im sdk 的账号密码
  GetImAuthData get imAuth => _imAuth.value;
  final _imAuth = (const ApiClientResult<GetImAuthData>()
              .dataFromCache(cacheKey: IMCacheKeys.imAuthCacheKey) ??
          GetImAuthData())
      .obs;

  final _selfIMInfo = (const ApiClientResult<GetSelfImInfoData>()
              .dataFromCache(cacheKey: IMCacheKeys.selfIMInfoCacheKey) ??
          GetSelfImInfoData())
      .obs;

  /// 获取登陆 im sdk 的账号密码
  Future<bool> getIMAuth() async {
    final userId = _userController.userId;
    if (userId != null) {
      try {
        final _result = await _imRepository.getIMAuth();
        if (_result.isDataValid) {
          // 更新
          _imAuth(_result.data);
          // 缓存本地
          _result.toCache(cacheKey: IMCacheKeys.imAuthCacheKey);
        }
      } catch (error, stackTrace) {
        Logger().debug(
          'getIMAuth',
          error: error,
          stackTrace: stackTrace,
        );
      }
    }
    return false;
  }

  /// 获取自己的 im 信息
  Future<bool> getSelfIMInfo() async {
    final userId = _userController.userId;
    if (userId != null) {
      try {
        final _result = await _imRepository.getSelfIMInfo();
        if (_result.isDataValid) {
          // 更新
          _selfIMInfo(_result.data);
          // 缓存本地
          _result.toCache(cacheKey: IMCacheKeys.selfIMInfoCacheKey);
        }
      } catch (error, stackTrace) {
        Logger().debug(
          'getSelfIMInfo',
          error: error,
          stackTrace: stackTrace,
        );
      }
    }
    return false;
  }

  /// 获取用户的 im 信息
  Future<bool> getUserIMInfo(String userId) async {
    try {
      _imRepository.getUserIMInfo(userId);
    } catch (error, stackTrace) {
      Logger().debug(
        'getUserIMInfo',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }
}
