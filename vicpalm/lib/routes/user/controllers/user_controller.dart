import 'dart:async';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/management_sas_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/merchant_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/overview_user_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/radar_merchant_main_store_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/settlement_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/user_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/user_merchant_function_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/user_statistics_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_tab_service.dart';
import 'package:flutter/widgets.dart';
import 'package:weclubbing_storage/weclubbing_storage.dart';

import '../services/user_service.dart';

/// 控制器
class UserController extends GetxController with UserService, UserTabService {
  /// 构造
  UserController();

  /// 登录控制器
  final _signController = Get.find<SignController>();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    if (_signController.isSignIn && userId != null) {
      if (userInfo.merchants != null && userInfo.merchants!.isNotEmpty) {
        _currentMercChantInfo(userInfo.merchants!.first);
      }
      getOverviewByMerchantCodeInUser();
      getManagementSasByMerchantCodeInUser();
      getUserMoney();
      getUserInfo();
      getMerchantInfo();
      getUserStatistics();
      getMainStoreRadarData();
      getUserMerchantFunction();
      return;
    }
    isMerchantMode = false;
  }

  /// 登录用户详情
  UserInfoResponseData get userInfo => _userInfo.value;
  final _userInfo = (const ApiClientResult<UserInfoResponseData>()
              .dataFromCache(cacheKey: UserCacheKeys.userInfoCacheKey) ??
          UserInfoResponseData())
      .obs;

  /// 设置登录用户详情
  set userInfo(UserInfoResponseData value) {
    _userInfo(value);
  }

  /// 用户 id
  String? get userId {
    final _id = userInfo.id ?? _signController.userId;
    return _id != null && _id.isNotEmpty ? _id : null;
  }

  /// 是否含有支付密码
  bool get havePin => _havePin.value;
  final _havePin = false.obs;

  /// 获取用户详情
  Future<UserInfoResponseData?> getUserInfo() async {
    if (userId != null) {
      final _result = await Future.wait(
        [
          getUserInfoByIdService(userId: userId!),
          checkPersonalHavePin(),
        ],
      );

      // 是否含有支付密码结果
      _havePin(_result[1] as bool);

      // 用户详情结果
      final _userInfoResult =
          _result[0] as ApiClientResult<UserInfoResponseData>?;
      if (_userInfoResult != null) {
        _userInfo(_userInfoResult.data);
        _userInfoResult.toCache(cacheKey: UserCacheKeys.userInfoCacheKey);
        return _userInfoResult.data;
      }
    }
  }

  /// 删除缓存登录用户信息
  void deleteCachedUserInfo() {
    _havePin(false);
    _userInfo(UserInfoResponseData());
    UserCacheKeys.userInfoCacheKey.cacheKeyRemoveCache;
  }

  /// 登录用户企业详情
  MerchantInfoResponseData get merchantInfo => _merchantInfo.value;
  final _merchantInfo = (const ApiClientResult<MerchantInfoResponseData>()
              .dataFromCache(cacheKey: UserCacheKeys.merchantInfoCacheKey) ??
          MerchantInfoResponseData())
      .obs;

  /// 设置登录用户企业详情
  set merchantInfo(MerchantInfoResponseData value) {
    _merchantInfo(value);
  }

  /// 登录用户企业代码
  String? get merchantCode => _merchantInfo.value.code;

  /// 登录用户企业代码是否有效
  bool get merchantCodeValid =>
      merchantCode != null && merchantCode!.isNotEmpty;

  /// 获取用户详情
  Future<MerchantInfoResponseData?> getMerchantInfo() async {
    if (userId != null) {
      final _result = await getMerchantInfoService();
      if (_result != null) {
        _merchantInfo(_result.data);
        _result.toCache(cacheKey: UserCacheKeys.merchantInfoCacheKey);
        return _result.data;
      }
    }
  }

  /// 删除缓存登录用户信息
  void deleteCachedMerchantInfo() {
    _merchantInfo(MerchantInfoResponseData());
    UserCacheKeys.merchantInfoCacheKey.cacheKeyRemoveCache;
  }

  /// 删除缓存用户信息统计
  void deleteCachedUserStatistics() {
    _userStatisticsEntity(UserStatisticsEntity());
    // 修改适配缓存，避免数据错乱
    const ApiClientResult<UserStatisticsEntity>().removeCache(
      cacheKey: UserCacheKeys.userStatisticsCacheKey,
      shouldAddUserIdPrefix: true,
    );
    // UserCacheKeys.userStatisticsCacheKey.cacheKeyRemoveCache;
  }

  /// 删除缓存我的收益实体
  void deleteCachedSettlement() {
    _settlementEntity(SettlementEntity());
    // 修改适配缓存，避免数据错乱
    const ApiClientResult<SettlementEntity>().removeCache(
      cacheKey: UserCacheKeys.userSettlementEntity,
      shouldAddUserIdPrefix: true,
    );
    // UserCacheKeys.userSettlementEntity.cacheKeyRemoveCache;
  }

  /// 删除缓存个人企业功能
  void deleteUserMerchantFunctionEntity() {
    _userMerchantFunctionEntity(UserMerchantFunctionEntity());
  }

  /// 删除缓存人员管理数据
  void deleteUserManagementSasReponseEntity() {
    _managementSasData(ManagementSasReponseEntity());
  }

  /// 是否免支付
  final _payOff = false.obs;

  /// 获取免支付
  bool get payOff => _payOff.value;

  /// 设置免支付
  set payOff(bool value) {
    _payOff(value);
  }

  /// 是否企业
  bool get isMerchant => _isMerchant.value;
  final _isMerchant = false.obs;

  /// 设置是否企业
  set isMerchant(bool value) => _isMerchant(value);

  /// 环境（购物、经营模式）
  bool get isMerchantMode => _isMerchantMode.value;
  final _isMerchantMode =
      false.fromCache(UserCacheKeys.merchantModeCacheKey).obs;

  /// 设置是否企业
  set isMerchantMode(bool value) {
    _isMerchantMode(value);
    value.toCache(UserCacheKeys.merchantModeCacheKey);
  }

  /// 设置是否是企业监听器
  Worker setIsMerchantModeListener(ValueChanged<bool> callback) {
    return ever(_isMerchantMode, callback);
  }

  /// 我的收益实体
  final _settlementEntity =
      (const ApiClientResult<SettlementEntity>().dataFromCache(
                cacheKey: UserCacheKeys.userSettlementEntity,
                shouldAddUserIdPrefix: true,
              ) ??
              SettlementEntity())
          .obs;

  /// 我的收益实体
  SettlementEntity get settlementEntity => _settlementEntity.value;

  /// 我的收益实体
  set settlementEntity(SettlementEntity settlementEntity) {
    _settlementEntity(settlementEntity);
  }

  /// 滑动构造函数实例化
  final _scrollController = ScrollController();

  /// 滑动控制器
  ScrollController get scrollController => _scrollController;

  /// 初始化切换企业位置的坐标点Y
  final _switchMerchantDy = 0.0.obs;

  ///
  double get switchMerchantDy => _switchMerchantDy.value;

  set switchMerchantDy(double value) {
    _switchMerchantDy(value);
  }

  /// 获取苹果刘海屏幕的高度
  final _hairBigLakeHeight = 30.0.obs;

  /// 外部获取筛选栏的高度
  double get hairBigLakeHeight => _hairBigLakeHeight.value;

  /// 设置筛选栏的高度
  set hairBigLakeHeight(double value) {
    _hairBigLakeHeight(value);
  }

  /// 切换企业部分的Y坐标点
  static final _keyBySwitchMerchant = GlobalKey().obs;

  ///
  GlobalKey get keyBySwitchMerchant => _keyBySwitchMerchant.value;

  set keyBySwitchMerchant(GlobalKey value) {
    _keyBySwitchMerchant(value);
  }

  /// 是否展示切换企业控件
  final _isShowSwitchMerchantList = false.obs;

  ///
  bool get isShowSwitchMerchantList => _isShowSwitchMerchantList.value;

  /// 赋值
  set isShowSwitchMerchantList(bool value) {
    _isShowSwitchMerchantList(value);
  }

  /// 高级管理列表 和 普通管理列表
  final _filterMerchantList = <String, List<UserInfoResponseDataMerchants>>{};

  ///
  Map<String, List> get filterMerchantList => _filterMerchantList;

  /// 切换当前是高级管理商家列表还是普通商家列表
  final _currentMerchantLevel = '高级管理'.obs;

  ///
  String get currentMerchantLevel => _currentMerchantLevel.value;

  ///
  set currentMerchantLevel(String value) {
    _currentMerchantLevel(value);
  }

  ///
  void changeCurrentMerchantLevel(String? value) {
    _currentMerchantLevel(value);
  }

  /// 下拉刷新
  Future onRefresh() async {
    if (userId != null) {
      if (userInfo.merchants != null && userInfo.merchants!.isNotEmpty) {
        _currentMercChantInfo(userInfo.merchants!.first);
      }
      getOverviewByMerchantCodeInUser();
      getManagementSasByMerchantCodeInUser();
      getUserStatistics();
      getUserMerchantFunction();
      getUserMoney();
      getUserInfo();
      //刷新了没有赋值，用户数据不变，改成getUserInfo
      //getUserInfoByIdService(userId: userId!);
      getMerchantInfo();
      getMainStoreRadarData();
    }
    return true;
  }

  /// 获取工作台切换企业距离顶部的高度
  void initWidgetBinding() {
    WidgetsBinding.instance!.addPostFrameCallback((Duration timeStamp) {
      initScrollController();
    });
  }

  /// 初始化企业切换的坐标点
  void initScrollController() {
    if (_keyBySwitchMerchant.value.currentContext!.findRenderObject() != null) {
      final RenderBox renderBox = _keyBySwitchMerchant.value.currentContext!
          .findRenderObject() as RenderBox;
      _switchMerchantDy(renderBox.localToGlobal(Offset.zero).dy);
    }
    // ignore: avoid_print
    print('当前获取到的距离顶部的高度：${_switchMerchantDy.value}');
  }

  /// 滑动到企业切换位置
  Future<void> onPressScrollToSwitchMerchant(Function callFn) async {
    if (!_switchMerchantDy.value.isNaN) {
      final double earthierHeight = 44 + _hairBigLakeHeight.value;
      await _scrollController.animateTo(
          _switchMerchantDy.value - earthierHeight,
          duration: const Duration(milliseconds: 200),
          curve: Curves.decelerate);

      const timeout = Duration(milliseconds: 0);
      Timer(timeout, () {
        callFn();
      });
    }
  }

  /// 弹出选择企业List
  void onPressPopSwitchMerchantList() {
    _isShowSwitchMerchantList(!_isShowSwitchMerchantList.value);
  }

  /// 获取过滤后的企业列表为高级管理和普通管理
  void getFilterMerchantList() {
    final Map<String, List<UserInfoResponseDataMerchants>>
        tempFilterMerchantList = {
      '高级管理': [],
      '普通管理': [],
    };

    if (userInfo.merchants != null) {
      for (final UserInfoResponseDataMerchants element in userInfo.merchants!) {
        if (element.role == 'merchant_owner' || element.role == 'clerk_owner') {
          tempFilterMerchantList['高级管理']?.add(element);
        } else if (element.permission != null && element.permission! > 0) {
          tempFilterMerchantList['高级管理']?.add(element);
        } else {
          tempFilterMerchantList['普通管理']?.add(element);
        }
      }
      _filterMerchantList.addAll(tempFilterMerchantList);
    }
  }

  /// 当前切换的企业
  final _currentMercChantInfo = UserInfoResponseDataMerchants().obs;

  ///
  UserInfoResponseDataMerchants get currentMerchantInfo =>
      _currentMercChantInfo.value;

  ///
  set currentMerchantInfo(UserInfoResponseDataMerchants value) {
    _currentMercChantInfo(value);
  }

  /// 点击切换企业item
  void changeMerchant(UserInfoResponseDataMerchants? item) {
    _currentMercChantInfo(item);
    getOverviewByMerchantCodeInUser();
    getManagementSasByMerchantCodeInUser();
    getUserMerchantFunction();
  }

  /// 入驻时间或者到期 时间
  final _checkInETTime = '到期时间：xxx年x月x日'.obs;

  ///
  String get checkInETTime => _checkInETTime.value;

  ///
  set checkInETTime(String value) {
    _checkInETTime(value);
  }

  ///
  final _overviewData = OverviewUserResponseEntity().obs;

  ///
  OverviewUserResponseEntity get overviewData => _overviewData.value;

  ///
  set overviewData(OverviewUserResponseEntity value) {
    _overviewData(value);
  }

  /// 获取客户数据
  Future<void> getOverviewByMerchantCodeInUser() async {
    try {
      String? userId;
      String merchantCode =
          _currentMercChantInfo.value.code ?? userInfo.merchantCode.toString();
      if (_currentMercChantInfo.value.role == 'clerk_manager' ||
          _currentMercChantInfo.value.role == 'clerk_normal') {
        userId = userId;
      }
      final _result = await getOverviewByMerchantCode(
          userId: userId, merchantCode: merchantCode);

      _overviewData(_result);
      _customerDataInOverview(_result!.sumCustomercount.toString());
    } catch (error, stackTrace) {
      Logger().debug(
        'getShelfGoods',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 人员管理中的客户数据
  final _customerDataInOverview = '0'.obs;

  ///
  String get customerDataInOverview => _customerDataInOverview.value;

  ///
  set customerDataInOverview(String value) {
    _customerDataInOverview(value);
  }

  /// 人员管理数据
  final _managementSasData = ManagementSasReponseEntity().obs;

  ///
  ManagementSasReponseEntity get managementSasData => _managementSasData.value;

  ///
  set managementSasData(ManagementSasReponseEntity value) {
    _managementSasData(value);
  }

  /// 获取人员管理数据
  Future<void> getManagementSasByMerchantCodeInUser() async {
    final _result = await getManagementSasByMerchantCode(
        merchantCode: userInfo.merchantCode.toString(),
        userId: userId.toString());
    _managementSasData(_result);
  }

  /// 获取用户收益金额
  Future<void> getUserMoney() async {
    Future.delayed(Duration.zero, () {
      getSettlementSum().then((value) {
        settlementEntity = value;
      });
    });
  }

  /// 用户信息统计实体
  final _userStatisticsEntity =
      (const ApiClientResult<UserStatisticsEntity>().dataFromCache(
                cacheKey: UserCacheKeys.userStatisticsCacheKey,
                shouldAddUserIdPrefix: true,
              ) ??
              UserStatisticsEntity())
          .obs;

  /// 用户信息统计实体
  UserStatisticsEntity get userStatisticsEntity => _userStatisticsEntity.value;

  /// 用户信息统计实体
  set userStatisticsEntity(UserStatisticsEntity value) {
    _userStatisticsEntity(value);
  }

  /// 获取用户信息统计
  Future<void> getUserStatistics() async {
    final _result = await getUserStatisticsReq();
    if (_result != null) {
      userStatisticsEntity = _result;
    }
  }

  /// 个人企业功能实体
  final _userMerchantFunctionEntity = UserMerchantFunctionEntity().obs;

  /// 个人企业功能实体
  UserMerchantFunctionEntity get userMerchantFunctionEntity =>
      _userMerchantFunctionEntity.value;

  /// 个人企业功能实体
  set userMerchantFunctionEntity(UserMerchantFunctionEntity value) {
    _userMerchantFunctionEntity(value);
  }

  /// 获取个人企业功能
  Future<void> getUserMerchantFunction() async {
    if (_signController.isSignIn && userId != null) {
      final _result = await getUserMerchantFunctionReq(
          userId: userId!, merchantCode: currentMerchantInfo.code);
      if (_result != null) {
        userMerchantFunctionEntity = _result;
      }
    }
  }

  /// 商家雷达-总店详情概况
  final _mainStoreRadarDataEntity = RadarMerchantMainStoreEntity().obs;

  /// 商家雷达-总店详情概况
  RadarMerchantMainStoreEntity get mainStoreRadarDataEntity =>
      _mainStoreRadarDataEntity.value;

  /// 商家雷达-总店详情概况
  set mainStoreRadarDataEntity(RadarMerchantMainStoreEntity value) {
    _mainStoreRadarDataEntity(value);
  }

  /// 获取总店商家雷达数据详情
  Future<void> getMainStoreRadarData() async {
    String? merchantCode;
    if (_signController.isSignIn && userInfo.merchantCode != null) {
      merchantCode = userInfo.merchantCode;
    } else if (userInfo.merchants != null && userInfo.merchants!.isNotEmpty) {
      ///没有用户merchantCode的取merchants第一个
      merchantCode = userInfo.merchants!.first.code;
    }
    if (merchantCode != null) {
      final _result =
          await getMainStoreRadarDataReq(merchantCode: merchantCode);
      if (_result != null) {
        mainStoreRadarDataEntity = _result;
      }
    }
  }

  /// 工作台tab页判断是否是自己管理的企业
  bool isMine() {
    return currentMerchantInfo.role == 'merchant_owner';
  }

  /// 工作台tab页是否显示二维码
  bool isShowUserTabQrCode() {
    return isMine() &&
        currentMerchantInfo.status != 2 &&
        _signController.isSignIn &&
        userInfo.merchantType != '365';
  }

  /// 工作台tab页是否显示企业类别和入住时间
  bool isShowUserTabMerchantType() {
    return isMine() && currentMerchantInfo.status != 2;
  }

  /// 工作台tab页是否显示分管权限入口
  bool isShowUserTabPermission() {
    if (userMerchantFunctionEntity.permissions == null) {
      return false;
    }
    List<PermissionsListItem> permissions =
        userMerchantFunctionEntity.permissions!;

    //权限列表里是否有权限
    bool hasPermission = false;
    for (int i = 0; i < permissions.length; i++) {
      PermissionsListItem item = permissions[i];
      if (item.status != null && item.status! > 0) {
        hasPermission = true;
        break;
      }
    }

    return hasPermission;
  }

  /// 工作台tab页是否显示客户数据
  bool isShowUserTabClientData() {
    return userMerchantFunctionEntity.merchantData != null &&
        userMerchantFunctionEntity.merchantData == true;
  }

  /// 工作台tab页是否显示企业升级入口
  bool isShowUserTabMerchantUpgrade() {
    return isMine() &&
        _signController.isSignIn &&
        userInfo.myMerchant != null &&
        userInfo.myMerchant!.upgradeAble == true;
  }

  /// 登录时异步请求相关数据
  Future<void> fetchWhenSignInSync() async {
    getUserMoney();
    getUserStatistics();
    getUserMerchantFunction();
    getManagementSasByMerchantCodeInUser();
  }

  /// 退出登录时清除相关数据
  Future<void> clearWhenSignOut() async {
    isMerchantMode = false;
    deleteCachedUserInfo();
    deleteCachedMerchantInfo();
    deleteCachedUserStatistics();
    deleteCachedSettlement();
    deleteUserMerchantFunctionEntity();
    deleteUserManagementSasReponseEntity();
  }
}
