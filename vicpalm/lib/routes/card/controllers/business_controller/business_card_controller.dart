import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/business_card_merchant_logo.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/business_functions_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/clerk_status_key.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/business_service.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_news_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/settle_key.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import '../other_card_details_controller.dart';

/// 控制器
class BusinessCardController extends GetxController with BusinessCardService {
  /// 初始化
  BusinessCardController();

  /// 名片详情数据控制器
  final _cardDetailController = Get.find<OtherCardDetailsController>();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 动态列表控制器
  final newDSListController = DSListController<CompanyNewsList>();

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

  /// 初始化数据
  void iniData() {
    CardInfoResponseData cardDetail = _cardDetailController.cardDetails;
    String tempPhone = '*******', tempWx = '******';
    if (isLookEachOther()) {
      tempPhone = cardDetail.phone ?? '******';
      tempWx = cardDetail.wx ?? '******';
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

  /// 是否有查看联系方式的权限
  /// todo: 通过控制器来获取值不踏实
  bool isLookEachOther() {
    bool isShow = true;
    if (!_cardDetailController.isMind) {
      isShow = _cardDetailController.cardDetails.lookEachOther == 1;
    }

    if (_cardDetailController.isMindStore) {
      isShow = true;
    }

    return isShow;
  }

  /// 获取企业logo
  void _getLogo() {
    String tempLogo = BusinessCardMerchantLogo
            .merchantLogos[_cardDetailController.cardDetails.merchantType] ??
        '';
    _logo(tempLogo);
  }

  ///
  String teamText() {
    String teamText = BusinessFunctions.colleagues;
    int? merchantTypeStatus = _userController.userInfo.merchantTypeStatus;

    if (merchantTypeStatus != null &&
        (merchantTypeStatus == 1 || merchantTypeStatus == 3) &&
        _userController.userInfo.merchantCode ==
            _cardDetailController.cardDetails.merchantCode) {
      teamText = BusinessFunctions.elite;
    }
    return teamText;
  }

  ///
  bool is365() {
    return _cardDetailController.cardDetails.merchantType ==
        SettleTypeKeys.personal365;
  }

  ///
  bool is365Store() {
    return _cardDetailController.cardDetails.merchantType ==
        SettleTypeKeys.personal365store;
  }

  ///
  bool isOffice() {
    return _cardDetailController.cardDetails.merchantType ==
        SettleTypeKeys.official;
  }

  /// 获取功能按钮的权限
  List<Map<String, dynamic>> getFunctions() {
    List<Map<String, dynamic>> tempWidgets = [
      <String, dynamic>{
        'text': BusinessFunctions.clerkEdit,
        'icon': 'assets/images/user/user_tab_page/icon_position.png',
        'isShow':
            (_cardDetailController.clerkStatusText == ClerkStatusText.ojbk) &&
                _cardDetailController.isMind
      },
      <String, dynamic>{
        'text': BusinessFunctions.poster,
        'icon': 'assets/images/user/user_tab_page/icon_position.png',
        'isShow': true
      },
      <String, dynamic>{
        'text': BusinessFunctions.share,
        'icon': 'assets/images/user/user_tab_page/icon_position.png',
        'isShow': true
      },
      <String, dynamic>{
        'text': BusinessFunctions.market,
        'icon': 'assets/images/user/user_tab_page/icon_position.png',
        'isShow': true
      },
      <String, dynamic>{
        'text': BusinessFunctions.takeClerk,
        'icon': 'assets/images/user/user_tab_page/icon_position.png',
        'isShow': _cardDetailController.isMind
      },
      <String, dynamic>{
        'text': BusinessFunctions.linkPhone,
        'icon': 'assets/images/user/user_tab_page/icon_position.png',
        'isShow': true
      },
      <String, dynamic>{
        'text': BusinessFunctions.exchange,
        'icon': 'assets/images/user/user_tab_page/icon_position.png',
        'isShow': !_cardDetailController.isMind
      },
      <String, dynamic>{
        'text': BusinessFunctions.teamIm,
        'icon': 'assets/images/user/user_tab_page/icon_position.png',
        'isShow': hasTeamAuth()
      },
      <String, dynamic>{
        'text': BusinessFunctions.myTeam,
        'icon': 'assets/images/user/user_tab_page/icon_position.png',
        'isShow': hasTeamAuth()
      },
      <String, dynamic>{
        'text': teamText(),
        'icon': 'assets/images/user/user_tab_page/icon_position.png',
        'isShow': hasTeamAuth()
      },
    ];
    return tempWidgets;
  }

  ///
  bool hasTeamAuth() {
    bool auth = _cardDetailController.isMind &&
        !is365() &&
        !is365Store() &&
        !isOffice();

    return auth;
  }

  /// 功能按钮的主要操作
  void handleFunction(String type) {
    if (type == BusinessFunctions.share) {
      share();
    }
  }

  /// 分享名片
  void share() {
    if (!isLookEachOther()) {
      DSToast.show(text: '该企业设置了不可分享');
      return;
    }
  }

  /// 置顶
  void handleTopNewsInClerk(String? id) async {
    assert(id != null || id != '');
    try {
      final _result = await topNewsInClerk(id: id!);
      if (_result != null && _result) {
        DSToast.show(text: '置顶成功');
        _cardDetailController.newsList.clear();
        newDSListController.silentRefresh();
      }
    } catch (error) {
      Logger().debug(
        'handleTopNewsInClerk',
        error: error,
      );
    }
  }

  /// 隐藏
  void handleNoShowNewsInClerk(String? id) async {
    assert(id != null || id != '');
    try {
      final _result = await isShowNewsInClerk(id: id!);
      if (_result != null && _result) {
        DSToast.show(text: '已经取消了该内容的展示');
        _cardDetailController.newsList.clear();
        newDSListController.silentRefresh();
      }
    } catch (error) {
      Logger().debug(
        'handleTopNewsInClerk',
        error: error,
      );
    }
  }
}
