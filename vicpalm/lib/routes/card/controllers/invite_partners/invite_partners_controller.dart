import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/industry_constant.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/apply/get_merchant_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/invite_partners/invite_partners_request.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/apply_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/promote_service.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 邀请海报控制器
class InvitePartnersController extends GetxController
    with PromoteService, ApplyService {
  /// 初始化
  InvitePartnersController();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {
    if (Get.arguments["item"] != null) {
      final item = Get.arguments["item"] as InvitePartnersRequest;

      if (item.role != null) {
        _role(item.role);
      }
      if ((item.merchantCode ?? "").isNotEmpty) {
        _merchantCode(item.merchantCode);
      }
      if (item.isShowRolesStatus != null) {
        _isShowRolesStatus(item.isShowRolesStatus);
      }
    }

    getMerchantInfoResult();
    getParamsSaveResult(roles: 0);
    getParamsSaveResult(roles: 1);
  }

  /// 是否显示分享面板
  final _isShare = false.obs;

  /// 获取是否显示分享面板
  bool get isShare => _isShare.value;

  /// 设置是否显示分享面板
  set isShare(bool value) {
    _isShare(value);
  }

  ///
  final _role = 0.obs;

  ///
  int get role => _role.value;

  ///
  set role(int value) {
    _role(value);
  }

  ///
  final _merchantCode = "".obs;

  ///
  String get merchantCode => _merchantCode.value;

  ///
  set merchantCode(String value) {
    _merchantCode(value);
  }

  ///
  final _isShowRolesStatus = 0.obs;

  ///
  int get isShowRolesStatus => _isShowRolesStatus.value;

  ///
  set isShowRolesStatus(int value) {
    _isShowRolesStatus(value);
  }

  ///
  final _qrDataStr0 = "".obs;

  ///
  String get qrDataStr0 => _qrDataStr0.value;

  ///
  set qrDataStr0(String value) {
    _qrDataStr0(value);
  }

  ///
  final _qrDataStr1 = "".obs;

  ///
  String get qrDataStr1 => _qrDataStr1.value;

  ///
  set qrDataStr1(String value) {
    _qrDataStr1(value);
  }

  /// 商家信息
  final _merchantInfo = MerchantInfoData().obs;

  /// 获取商家信息
  MerchantInfoData get merchantInfo => _merchantInfo.value;

  /// 设置商家信息
  set merchantInfo(MerchantInfoData value) {
    _merchantInfo(value);
  }

  /// 保存请求参数, 参数随便添加
  Future<String> getParamsSaveResult({int roles = 0}) async {
    final Map<String, String> params = {};

    if ((_userController.userInfo.id ?? "").isEmpty) {
      DSToast.show(text: "用户id为空");
      return "";
    }

    if ((_userController.userInfo.code ?? "").isEmpty) {
      DSToast.show(text: "用户code为空");
      return "";
    }
    if ((_userController.userInfo.promoterCode ?? "").isEmpty) {
      DSToast.show(text: "用户promoterCode为空");
      return "";
    }

    if (merchantCode.isEmpty) {
      DSToast.show(text: "商家merchantCode为空");
      return "";
    }

    final batchShare = Util.getBatchShare(userId: _userController.userInfo.id!);

    params["higherLevelCode"] = _userController.userInfo.code!;
    params["merchantCode"] = merchantCode;
    params["invite"] = "true";
    params["role"] = roles.toString();
    params["batchShare"] = batchShare;
    params["key"] = "applyPartner";

    getParamsSave().then((value) {
      if (value != null) {
        return IndustryConstant.minCode_clerkApply + "?batchId=" + value;
      } else {
        return IndustryConstant.minCode_clerkApply +
            "?" +
            "user=" +
            _userController.userInfo.code! +
            "&id=" +
            merchantCode +
            "&invite=true" +
            "&role=" +
            roles.toString() +
            "&batchShare=" +
            batchShare;
      }
    });

    return "";
  }

  /// 获取商家信息
  Future<void> getMerchantInfoResult() async {
    if (merchantCode.isEmpty) {
      DSToast.show(text: "商家merchantCode为空");
      return;
    }
    getMerchantInfo(
      merchantCode: merchantCode,
    ).then((value) {
      if (value != null) {
        _merchantInfo(value);
      }
    });
  }
}
