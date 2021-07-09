import 'dart:convert';

import 'package:weclubbing_storage/weclubbing_storage.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';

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
  Future<void> init() async {
    getUserInfoFromCacheAndRemote();
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 业务逻辑 start ------------------------------------------------------------

  /// 业务逻辑 end --------------------------------------------------------------

  /// 以下为数据层驱动，请勿修改 ----------------------------------------------------

  /// 登录用户详情
  UserInfoModel get userInfo => _userInfo.value;
  final _userInfo = UserInfoModel().obs;

  /// 从缓存获取登录用户信息
  Future<void> getUserInfoFromCacheAndRemote() async {
    final jsonString = MMKVStorage().getString(UserCacheKeys.userInfoCacheKey);
    if (jsonString != null) {
      UserInfoResponseModel _data;
      _data = UserInfoResponseModel.fromJson(
        json.decode(jsonString) as Map<String, dynamic>,
      );
      if (_data.data != null) {
        // 更新
        _userInfo(_data.data);
        // 从服务器获取最新登录用户信息
        getUserInfoById(UserInfoRequestModel(_data.data!.id));
      }
    }
  }

  /// 获取登录用户信息
  Future<UserInfoModel?> getUserInfoById(UserInfoRequestModel params) async {
    if (params.userId == null) {
      return null;
    }
    UserInfoResponseModel? _data;
    try {
      // 请求
      _data = await _userRepository.getUserInfo(params.userId!);
    } catch (error, stackTrace) {
      Logger().debug(
        'getUserInfoById',
        error: error,
        stackTrace: stackTrace,
      );
    }
    // 有效判断
    if (_data != null && _data.result! && _data.data != null) {
      // 更新
      _userInfo(_data.data);
      // 缓存
      cacheUserInfo(_data);
      return _data.data!;
    }
    return null;
  }

  /// 缓存登录用户信息
  bool cacheUserInfo(UserInfoResponseModel data) {
    return MMKVStorage().setString(
      UserCacheKeys.userInfoCacheKey,
      json.encode(data.toJson()),
    );
  }

  /// 删除缓存登录用户信息
  bool deleteCachedUserInfo() {
    _userInfo(UserInfoModel());
    MMKVStorage().removeValue(UserCacheKeys.userInfoCacheKey);
    return true;
  }
}
