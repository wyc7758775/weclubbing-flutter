import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/apply_service.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/card_service.dart';

/// 控制器
class ApplyCardController extends GetxController
    with ApplyService, CardService {
  /// 初始化
  ApplyCardController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {}

  /// 获取企业名片申请状态
  Future<void> getClerkApplyStateResult() async {
    getClerkApplyState(
      merchantCode: "",
    ).then((value) {
      // if (value != null) {}
    });
  }

  /// 获取商家信息
  Future<void> getMerchantInfoResult() async {
    getMerchantInfo(
      merchantCode: "",
    ).then((value) {
      if (value != null) {}
    });
  }

  /// 获取所有名片模板
  Future<void> getStyleAllResult() async {
    getStyleAll().then((value) {
      if (value != null) {}
    });
  }

  /// 申请企业名片
  Future<void> handleApplyMerchantClerk() async {
    applyMerchantClerk(
      merchantCode: '',
      name: '',
    ).then((value) {});
  }

  @override
  void dispose() {
    super.dispose();
  }
}
