import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';

/// 控制器
class EditCardController extends GetxController {
  /// 初始化
  EditCardController();

  /// 名片详情控制器
  final _otherCardDetailsController = Get.find<OtherCardDetailsController>();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {
    // name = _otherCardDetailsController.otherCardDetails.name ?? "";
    // position = _otherCardDetailsController.otherCardDetails.position ?? "";
    // phone = _otherCardDetailsController.otherCardDetails.phone ?? "";
    // weChat = _otherCardDetailsController.otherCardDetails.wx ?? "";
    // avatar = _otherCardDetailsController.otherCardDetails.headimg ?? "";
  }

  /// 后台返回的头像oss链接
  final _avatar = "".obs;

  ///  外界获取头像oss链接
  String get avatar => _avatar.value;

  /// 外界设置头像oss链接
  set avatar(String value) {
    _avatar(value);
  }

  /// 名字
  final _name = "".obs;

  /// 外界获取名字
  String get name => _name.value;

  /// 外界设置名字
  set name(String value) {
    _name(value);
  }

  /// 职位
  final _position = "".obs;

  /// 外界获取职位
  String get position => _position.value;

  /// 外界设置职位
  set position(String value) {
    _position(value);
  }

  /// 手机号码
  final _phone = "".obs;

  /// 外界获取手机号码
  String get phone => _phone.value;

  /// 外界设置手机号码
  set phone(String value) {
    _phone(value);
  }

  /// 微信
  final _weChat = "".obs;

  /// 外界获取微信
  String get weChat => _weChat.value;

  /// 外界设置微信
  set weChat(String value) {
    _weChat(value);
  }
}
