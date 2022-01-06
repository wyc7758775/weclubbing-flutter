import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_expire_mine_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/promote_service.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/11/4 15:58
/// 说明: 邀请开通名片控制器
class InviteCardController extends GetxController with PromoteService {
  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 初始化
  InviteCardController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {
    // getParamsSaves();
  }

  /// 菊花码
  final _qrUrl = "".obs;

  /// 获取菊花码
  String get qrUrl => _qrUrl.value;

  /// 设置菊花码
  set qrUrl(String value) {
    _qrUrl(value);
  }

  /// 获取请求参数
  Future<void> getParamsSaves() async {
    final Map<String, String> params = {};

    if ((_userController.userInfo.id ?? "").isEmpty) {
      DSToast.show(text: "用户id为空");
      return;
    }

    if ((_userController.userInfo.code ?? "").isEmpty) {
      DSToast.show(text: "用户code为空");
      return;
    }
    if ((_userController.userInfo.promoterCode ?? "").isEmpty) {
      DSToast.show(text: "用户promoterCode为空");
      return;
    }

    params["higherLevelCode"] = _userController.userInfo.code!;
    params["promoterCode"] = _userController.userInfo.promoterCode!;
    params["key"] = "edit365";
    params["batchShare"] = "";

    getParamsSave().then((value) {
      if (value != null) {
        getWxmlQrcodeMap(
          scene: 'batchId=$value',
          userId: _userController.userInfo.id!,
          page: 'pages/transfer/index',
        ).then((value) {
          if (value != null) {
            _qrUrl(value);
          }
        });
      }
    });
  }
}
