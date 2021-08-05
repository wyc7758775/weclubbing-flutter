import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/check_in/constants/constants_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/check_in/services/check_in_service.dart';
import 'package:flutter/cupertino.dart';

/// 控制器
class CheckInController extends GetxController with CheckInService {
  /// 初始化
  CheckInController();

  /// 入驻类型下标
  final _currentIndex = 0.obs;

  /// 设置下标
  set currentIndex(int newValue) {
    _currentIndex(newValue);
  }
  ///入驻类型下标
  int get currentIndex => _currentIndex.value;

  /// 企业名称
  final _name = "".obs;

  /// 设置下标
  set name(String newValue) {
    _name(newValue);
  }
  ///入驻类型下标
  String get name => _name.value;

  /// 企业短名称
  final _shortName = "".obs;

  /// 设置下标
  set shortName(String newValue) {
    _shortName(newValue);
  }
  ///入驻类型下标
  String get shortName => _shortName.value;

  ///联系电话
  final _phone = "".obs;
  /// 设置下标
  set phone(String newValue) {
    _phone(newValue);
  }
  ///入驻类型下标
  String get phone => _phone.value;

  /// 初始化
  void init() {
    getCheckInFeeList();
    getServiceList();
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

}