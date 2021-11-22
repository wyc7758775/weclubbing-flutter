import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/business_card_merchant_logo.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';

import '../other_card_details_controller.dart';

/// 控制器
class BusinessCardController extends GetxController {
  /// 初始化
  BusinessCardController();

  /// 名片详情数据控制器
  final _cardDetailController = Get.find<OtherCardDetailsController>();

  ///
  final _cardPhone = ''.obs;

  ///
  String get cardPhone => _cardPhone.value;

  ///
  set cardPhone(String value) {
    _cardPhone(value);
  }

  ///
  final _cardWx = ''.obs;

  ///
  String get cardWx => _cardWx.value;

  ///
  set cardWx(String value) {
    _cardWx(value);
  }

  ///
  final _logo = ''.obs;

  ///
  String get logo => _logo.value;

  ///
  set logo(String value) {
    _logo(value);
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    iniData();
  }

  /// 初始化控制器
  Future<void> init() async {}

  /// 初始化数据
  void iniData() {
    CardInfoResponseData cardDetail = _cardDetailController.cardDetails;
    String tempPhone = '**********', tempWx = '*********';
    if (isLookEachOther()) {
      tempPhone = cardDetail.phone ?? '';
      tempWx = cardDetail.wx ?? '';
    }
    _cardPhone(tempPhone);
    _cardWx(tempWx);
    _getLogo();
  }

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

  ///
  bool isLookEachOther(
      {bool isMind = false, bool isMindStore = false, int lookEachOther = 0}) {
    bool isShow = _cardDetailController.isMindStore ||
        (!_cardDetailController.isMind &&
            (_cardDetailController.cardDetails.lookEachOther != 0));

    return isShow;
  }

  /// 获取企业logo
  void _getLogo() {
    String tempLogo = BusinessCardMerchantLogo
            .merchantLogos[_cardDetailController.cardDetails.merchantType] ??
        '';
    _logo(tempLogo);
  }
}
