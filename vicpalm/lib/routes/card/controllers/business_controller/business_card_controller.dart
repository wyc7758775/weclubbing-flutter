import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';

/// 控制器
class BusinessCardController extends GetxController {
  /// 初始化
  BusinessCardController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {}

  /// 跳转企业主页
  void navMerchant(String merchantCode) {
    if (merchantCode == '') return;
    Get.toNamed<dynamic>(CompanyPageKeys.companyDetailsPage,
        arguments: merchantCode);
  }

  /// 导航
  /// todo: 名片详情返回商家的经纬度就好了
  void navMap(CardInfoResponseData? cardDetail) {
    Get.toNamed<dynamic>(CompanyPageKeys.merchantNavigation, parameters: {
      "name": cardDetail?.merchantName ?? '名片',
      "lat": '0',
      "lng": '0',
      "address": cardDetail?.addr ?? ''
    });
  }
}
