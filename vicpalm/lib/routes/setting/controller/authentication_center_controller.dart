import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/models/setting_get_authentication_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/services/setting_authentication_canter_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class SettingAuthenticationCenterController extends GetxController
    with SettingAuthenticationCenterService {
  /// 构造
  SettingAuthenticationCenterController();

  /// 用户控制器
  final userController = Get.find<UserController>();

  /// 手机认证信息
  SettingGetAuthenticationInfoData get phoneAuthInfo => _phoneAuthInfo.value;
  final _phoneAuthInfo = SettingGetAuthenticationInfoData().obs;

  /// 是否已认证手机
  int get validPhone => phoneAuthInfo.status == 2 &&
          phoneAuthInfo.url != null &&
          phoneAuthInfo.url!.isNotEmpty &&
          phoneAuthInfo.url == userController.userInfo.phone
      ? 2
      : 0;

  /// 身份认证信息
  SettingGetAuthenticationInfoData get idCardAuthInfo => _idCardAuthInfo.value;
  final _idCardAuthInfo = SettingGetAuthenticationInfoData().obs;

  /// 资质认证信息
  SettingGetAuthenticationInfoData get licenseAuthInfo =>
      _licenseAuthInfo.value;
  final _licenseAuthInfo = SettingGetAuthenticationInfoData().obs;

  /// 是否已认证微信
  int get validWechat => userController.userInfo.unionid != null &&
          userController.userInfo.unionid!.isNotEmpty
      ? 2
      : 0;

  /// 苹果认证信息
  SettingGetAuthenticationInfoData get appleAuthInfo => _appleAuthInfo.value;
  final _appleAuthInfo = SettingGetAuthenticationInfoData().obs;

  /// 是否推广员
  bool get isPromoter => userController.userInfo.promoter == 1;

  /// 初始化
  Future<DSLoaderEvent> getAuthenticationInfo() async {
    final _result = await Future.wait([
      getAuthenticationInfoService(type: 'phone'),
      getAuthenticationInfoService(type: 'idCard'),
      if (isPromoter) getAuthenticationInfoService(type: 'license'),
      if (GetPlatform.isIOS) getAuthenticationInfoService(type: 'apple'),
    ]);
    if (_result[0] != null && _result[0]!.isDataValid) {
      _phoneAuthInfo(_result[0]!.data);
    }
    if (_result[1] != null && _result[1]!.isDataValid) {
      _idCardAuthInfo(_result[1]!.data);
    }
    if (isPromoter && _result[2] != null && _result[2]!.isDataValid) {
      _licenseAuthInfo(_result[2]!.data);
    }
    if (GetPlatform.isIOS && _result[3] != null && _result[3]!.isDataValid) {
      _appleAuthInfo(_result[3]!.data);
    }
    return const DSLoaderEvent.done();
  }
}
