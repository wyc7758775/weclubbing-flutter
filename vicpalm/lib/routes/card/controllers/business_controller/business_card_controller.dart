import 'package:aliyun_oss/aliyun_oss.dart';
import 'package:azlistview/azlistview.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/business_button_icon_colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/business_card_merchant_logo.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/business_card_route_kyes.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/business_functions_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/clerk_status_key.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/address_book/edit_temporary_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_mall_goods_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/invite_partners/invite_partners_request.dart';

import 'package:com_weclubbing_vicpalm/routes/card/models/my_card/business_colleague_card_item_entity.dart';

import 'package:com_weclubbing_vicpalm/routes/card/models/my_card/business_card_exchange_list_entity.dart';

import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/business/card/business_card_exchange.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/business/self_team/self_team_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/card_details_common_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/business_service.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/card_service.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/aliyun_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';

import 'package:com_weclubbing_vicpalm/routes/im/models/get_im_member_list_entity.dart';

import 'package:com_weclubbing_vicpalm/routes/im/pages/chat_detail.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_news_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/settle_key.dart';
import 'package:com_weclubbing_vicpalm/routes/share/widget/share.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:contacts_service/contacts_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:im_flutter_sdk/im_flutter_sdk.dart';

import 'package:lpinyin/lpinyin.dart';

import 'package:url_launcher/url_launcher.dart';

import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

import '../other_card_details_controller.dart';

/// 控制器
class BusinessCardController extends GetxController
    with BusinessCardService, CardService {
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

  /// 是否正在播放音频
  final _isPlayRecord = false.obs;

  ///
  bool get isPlayRecord => _isPlayRecord.value;

  ///
  set isPlayRecord(bool value) {
    _isPlayRecord(value);
  }

  /// 当前点击的商品数据
  final _currentProduct = GetCardMallGoodsListResponseDataList().obs;

  ///
  GetCardMallGoodsListResponseDataList get currentProduct =>
      _currentProduct.value;

  ///
  set currentProduct(GetCardMallGoodsListResponseDataList value) {
    _currentProduct(value);
  }

  /// 旗下精英数
  final _countByParent = 0.obs;

  ///
  int get countByParent => _countByParent.value;

  ///
  set countByParent(int value) {
    _countByParent(value);
  }

  /// 是否可以切换
  final _isShowMerchantList = false.obs;

  ///
  bool get isShowMerchantList => _isShowMerchantList.value;

  ///
  set isShowMerchantList(bool value) {
    _isShowMerchantList(value);
  }

  /// 允许合伙人互看名片
  final _switchAllowSeeValue = false.obs;

  ///
  bool get switchAllowSeeValue => _switchAllowSeeValue.value;

  ///
  set switchAllowSeeValue(bool value) {
    _switchAllowSeeValue(value);
    changeSwitchAllowModify(value, 'lookCard');
  }

  /// 允许申请名片不需要审核
  final _switchAllowAuditValue = false.obs;

  ///
  bool get switchAllowAuditValue => _switchAllowAuditValue.value;

  set switchAllowAuditValue(bool value) {
    _switchAllowAuditValue(value);
    changeSwitchAllowModify(value, 'config');
  }

  /// 允许合伙人修改职位名称
  final _switchAllowModifyValue = false.obs;

  ///
  bool get switchAllowModifyValue => _switchAllowModifyValue.value;

  set switchAllowModifyValue(bool value) {
    _switchAllowModifyValue(value);
    changeSwitchAllowModify(value, 'modify');
  }

  final _iconColors = <String, int>{
    'bgColor': 0xff45A2F4,
    'iconColor': 0xffffffff,
  }.obs;

  ///
  Map<String, int> get iconColors => _iconColors;

  set iconColors(Map<String, int> value) {
    _iconColors(value);
  }

  /// 名片详情
  final _cardDetail = CardInfoResponseData().obs;

  ///
  CardInfoResponseData get cardDetail => _cardDetail.value;

  ///
  set cardDetail(CardInfoResponseData value) {
    _cardDetail(value);
  }

  /// 是否显示头部
  final _showListHead = false.obs;

  ///
  bool get showListHead => _showListHead.value;

  ///
  set showListHead(bool value) {
    _showListHead(value);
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
    _cardDetail(cardDetail);
    if (cardDetail.merchantCode != null &&
        _userController.userInfo.merchantCode != null &&
        cardDetail.merchantCode == _userController.userInfo.merchantCode) {
      _showListHead(true);
    }
    String tempPhone = '*******', tempWx = '******';
    if (isLookEachOther()) {
      tempPhone = cardDetail.phone ?? '******';
      tempWx = cardDetail.wx ?? '******';
    }
    _cardPhone(tempPhone);
    _cardWx(tempWx);
    _cardDetailController.signContextLast = signContextDefault();
    getCountByParentUserIdAndCode();

    getTheEliteMemberList(skip: 1, limit: 10000);
    if (_userController.merchantInfo.lookEachOther != null) {
      _switchAllowSeeValue(
          _userController.merchantInfo.lookEachOther == 1 ? true : false);
    }

    getMenuNames();

    _iconColors(BusinessIconColors.getColors(cardDetail.styleId ?? ''));
    _cardDetailController.iconColorByInvite = {
      'bgColor':
          BusinessIconColors.getColors(cardDetail.styleId ?? '')['bgColor']
              as int,
      'fontColor': 0xffffffff,
    };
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
  String getLogo(String? merchantType) {
    String tempMerchantType =
        merchantType ?? _cardDetailController.cardDetails.merchantType ?? '';
    String tempLogo =
        BusinessCardMerchantLogo.merchantLogos[tempMerchantType] ?? '';
    return tempLogo;
  }

  /// 获取旗下精英和企业同事
  String teamText() {
    String teamText = BusinessFunctions.colleagues.tr;
    int? merchantTypeStatus = _userController.userInfo.merchantTypeStatus;

    if (merchantTypeStatus != null &&
        (merchantTypeStatus == 1 || merchantTypeStatus == 3) &&
        _userController.userInfo.merchantCode ==
            _cardDetailController.cardDetails.merchantCode) {
      teamText = BusinessFunctions.elite.tr;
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

  /// 是否显示旗下精英
  bool isShowCopartner() {
    bool isShow = false;

    List<String> auths = [
      SettleTypeKeys.personal365,
      SettleTypeKeys.personal365store,
      SettleTypeKeys.mainStore,
      SettleTypeKeys.branchStore
    ];
    isShow = auths.contains(_cardDetailController.cardDetails.merchantType);
    return isShow;
  }

  /// 是否有我的团队的权限
  bool hasTeamAuth() {
    bool auth = _cardDetailController.isMind &&
        !is365() &&
        !is365Store() &&
        !isOffice();

    return auth;
  }

  /// 获取默认的名片签名
  String signContextDefault() {
    CardInfoResponseData cardDetails = _cardDetailController.cardDetails;
    String text = '这是我的名片，请惠存';
    String name = cardDetails.merchantShortName ??
        cardDetails.merchantName ??
        cardDetails.company ??
        '';
    if (name != '') {
      text = '$name ${cardDetails.name ?? ''}的名片，请惠存';
    }

    return text;
  }

  /// 获取功能按钮的权限
  /// router 代表该按钮的功能是跳转路由
  List<Map<String, dynamic>> getFunctions() {
    List<Map<String, dynamic>> tempWidgets = [
      <String, dynamic>{
        'text': BusinessFunctions.jumpMiniProgram.tr,
        'icon': WBIcons.icon_crm_outline,
        'isShow': true,
      },
      <String, dynamic>{
        'text': BusinessFunctions.clerkEdit.tr,
        'icon': WBIcons.icon_square_edit_fill,
        'isShow':
            (_cardDetailController.clerkStatusText == ClerkStatusText.ojbk) &&
                _cardDetailController.isMind,
      },
      <String, dynamic>{
        'text': BusinessFunctions.poster.tr,
        'icon': WBIcons.icon_square_image_fill,
        'isShow': true,
        'router': BusinessCardRouteKeys.dailyPoster,
      },
      <String, dynamic>{
        'text': BusinessFunctions.share.tr,
        'icon': WBIcons.icon_share_arrow_fill,
        'isShow': true,
      },
      <String, dynamic>{
        'text': BusinessFunctions.market.tr,
        'icon': WBIcons.icon_commodity_fill,
        'isShow': true,
      },
      <String, dynamic>{
        'text': BusinessFunctions.takeClerk.tr,
        'icon': WBIcons.icon_square_photograph_fill,
        'isShow': _cardDetailController.isMind,
        'router': BusinessCardRouteKeys.takeClerk,
      },
      <String, dynamic>{
        'text': BusinessFunctions.linkPhone.tr,
        'icon': WBIcons.icon_phone_fill,
        'isShow': true,
      },
      <String, dynamic>{
        'text': BusinessFunctions.exchange.tr,
        'icon': WBIcons.icon_exchange_fill,
        'isShow': !_cardDetailController.isMind,
      },
      <String, dynamic>{
        'text': BusinessFunctions.teamIm.tr,
        'icon': WBIcons.icon_square_comunite_fill,
        'isShow': hasTeamAuth(),
        'router': BusinessCardRouteKeys.teamIm,
      },
      <String, dynamic>{
        'text': BusinessFunctions.myTeam.tr,
        'icon': WBIcons.icon_shared_partner_fill,
        'isShow': hasTeamAuth(),
        'router': BusinessCardRouteKeys.myTeam,
      },
      <String, dynamic>{
        'text': teamText(),
        'icon': WBIcons.icon_team_fill,
        'isShow': hasTeamAuth(),
        'router': BusinessCardRouteKeys.colleagueAddressList,
      },
    ];
    return tempWidgets;
  }

  /// 功能按钮的主要操作
  void handleFunction(String type) {
    if (type == BusinessFunctions.share.tr) {
      share();
    } else if (type == BusinessFunctions.market.tr) {
      scrollMarket();
    } else if (type == BusinessFunctions.exchange.tr) {
      DSDialog.show(
        titleText: 'exchange_title'.tr,
        contentWidget: const BusinessCardExchange(),
        cancelText: 'cancel_exchange'.tr,
        confirmText: 'confirm_exchange'.tr,
        dialogThemeData: const DSDialogThemeData(
          contentPadding: EdgeInsets.all(0),
        ),
        onConfirm: confirmExchangeClerk,
      );
    } else if (type == BusinessFunctions.linkPhone.tr) {
      linkPhoneShow();
    }
  }

  ///
  void linkPhoneShow() {
    DSActionSheet.show(
      actions: <DSActionSheetItem>[
        DSActionSheetItem(
          name: 'call_up'.tr,
        ),
        DSActionSheetItem(
          name: 'save_address_list'.tr,
        ),
      ],
      onSelect: (item, index) async {
        if (index == 0) {
          callUp();
        } else if (index == 1) {
          saveLinkManToAddressList();
        }
      },
      cancelText: 'cancel'.tr,
      fullWidth: true,
    );
  }

  /// 打电话
  void callUp() async {
    String url = 'tel: ${_cardDetailController.cardDetails.phone}';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      DSToast.show(text: "无法拨号，错误码304");
    }
  }

  /// 保存新的通讯录到本地
  void saveLinkManToAddressList() async {
    try {
      final newContact = Contact(
        displayName: _cardDetailController.cardDetails.name,
        givenName: _cardDetailController.cardDetails.name,
        company: _cardDetailController.cardDetails.company,
        phones: [
          Item(
            label: 'mobile',
            value: _cardDetailController.cardDetails.phone,
          ),
        ],
        emails: [
          Item(
            label: "work",
            value: _cardDetailController.cardDetails.email,
          )
        ],
      );
      await ContactsService.addContact(
        newContact,
      );
      DSToast.show(text: 'success_save_address_list'.tr);
    } catch (error) {
      Logger().debug('saveLinkManToAddressList', error: error);
    }
  }

  /// 分享名片
  void share() {
    if (!isLookEachOther()) {
      DSToast.show(text: 'no_permissions_share'.tr);
      return;
    }

    Share.shareCard(cardData: _cardDetailController.cardDetails);
  }

  /// 名片商城
  /// todo: 说是拿不到可以滑动的views？？？不理解
  void scrollMarket() {
    _cardDetailController.scrollController.animateTo(
      400,
      duration: const Duration(milliseconds: 200),
      curve: Curves.decelerate,
    );
  }

  ///
  ScrollController newsTypeScrollController = ScrollController();

  /// 点击动态item
  void handleNewsType(String? type, String typeName, int index) async {
    futureLoading(() async {
      _cardDetailController.curNewsType = type ?? '';
      _cardDetailController.newsList.clear();
      await newDSListController.silentRefresh();

      double offset = 68 * (index.toDouble() + 1);
      if (type == '') {
        offset = 0;
      }
      newsTypeScrollController.animateTo(
        offset,
        duration: const Duration(milliseconds: 200),
        curve: Curves.decelerate,
      );
    });
  }

  /// 置顶
  void handleTopNewsInClerk(String? id) async {
    assert(id != null || id != '');
    futureLoading(() async {
      try {
        final _result = await topNewsInClerk(id: id!);
        if (_result != null && _result) {
          _cardDetailController.newsList.clear();
          await newDSListController.silentRefresh();
          DSToast.show(text: '置顶成功');
        }
      } catch (error) {
        Logger().debug(
          'handleTopNewsInClerk',
          error: error,
        );
      }
    });
  }

  /// 隐藏动态
  void handleNoShowNewsInClerk(String? id) async {
    assert(id != null || id != '');
    futureLoading(() async {
      try {
        final _result = await isShowNewsInClerk(id: id!);
        if (_result != null && _result) {
          _cardDetailController.newsList.clear();
          newDSListController.silentRefresh();
          DSToast.show(text: '已经取消了该内容的展示');
        }
      } catch (error) {
        Logger().debug(
          'handleTopNewsInClerk',
          error: error,
        );
      }
    });
  }

  ///
  void futureLoading(Function callFunction) async {
    var _toastCancelFunc =
        DSToast.show(type: DSToastType.loading, text: 'loading'.tr);
    await callFunction();
    _toastCancelFunc();
  }

  /// 获取旗下精英人数
  void getCountByParentUserIdAndCode() async {
    CardInfoResponseData cardDetail = _cardDetailController.cardDetails;
    try {
      final _result = await countByParentUserIdAndCode(
          merchantCode: cardDetail.merchantCode ?? '',
          userId: cardDetail.userId ?? '');
      if (_result != null) {
        _countByParent(_result);
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'checkFollow',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  ///
  final ItemScrollController itemScrollController = ItemScrollController();

  ///
  final originList = <LanguagesItsElite>[].obs;

  ///
  final dataList = <LanguagesItsElite>[].obs;

  /// 获取旗下精英列表
  void getTheEliteMemberList({
    required int skip,
    required int limit,
    String? filter,
  }) async {
    CardInfoResponseData cardDetail = _cardDetailController.cardDetails;
    try {
      final _result = await getMerchantClerkLists(
          skip: skip,
          limit: limit,
          merchantCode: cardDetail.merchantCode ?? '',
          filter: filter);
      if (_result.data != null) {
        if (_result.data!.isNotEmpty) {
          List<BusinessColleagueCardItemData> groupsClerks = _result.data ?? [];
          originList.assignAll(groupsClerks.map((v) {
            LanguagesItsElite model = LanguagesItsElite.fromJson(v.toJson());
            final String tag = PinyinHelper.getFirstWordPinyin(model.name)
                .substring(0, 1)
                .toUpperCase();
            if (v.id != null) {
              model.id = int.parse(v.id!);
              model.headimg = v.headimg;
              model.merchantCode = v.merchantCode;
              model.userId = v.userId;
              model.role = v.role;
              if (RegExp("[A-Z]").hasMatch(tag)) {
                model.tagIndex = tag;
              } else {
                model.tagIndex = "#";
              }
            }
            return model;
          }).toList());

          _handleList(originList);
        }
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getTheEliteMemberList',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  void _handleList(List<LanguagesItsElite> list) {
    dataList.clear();
    if (ObjectUtil.isEmpty(list)) {
      return;
    }
    dataList.addAll(list);

    // A-Z sort.
    SuspensionUtil.sortListBySuspensionTag(dataList);

    // show sus tag.
    SuspensionUtil.setShowSuspensionStatus(dataList);

    // setState(() {});

    if (itemScrollController.isAttached) {
      itemScrollController.jumpTo(index: 0);
    }
  }

  /// 路由跳转
  void navRoutes<T>(
    BusinessCardRouteKeys key,
  ) {
    ThrottleHelper.throttle('clerk_nav', () {
      Map<BusinessCardRouteKeys, Function> routes = {
        BusinessCardRouteKeys.merchantIndex: navMerchant,
        BusinessCardRouteKeys.navigate: navMap,
        BusinessCardRouteKeys.dailyPoster: navDailyPoster,
        BusinessCardRouteKeys.teamIm: navTeamIm,
        BusinessCardRouteKeys.liveRoom: navLiveRoom,
        BusinessCardRouteKeys.myTeam: navMyTeam,
        BusinessCardRouteKeys.takeClerk: navTakeClerk,
        BusinessCardRouteKeys.colleagueAddressList: navColleagueAddressList,
        BusinessCardRouteKeys.goods: navGoodsDetail,
        BusinessCardRouteKeys.signIn: navSignIn,
        BusinessCardRouteKeys.addPartner: navPartnerSearch,
        BusinessCardRouteKeys.clerkQr: navClerkQr,
      };
      routes[key]!();
    });
  }

  /// 跳转企业主页
  void navMerchant() {
    Get.toNamed<dynamic>(CompanyPageKeys.companyDetailsPage,
        arguments: _cardDetailController.cardDetails.merchantCode);
  }

  /// 导航
  /// todo: 名片详情返回商家的经纬度就好了
  void navMap([Map<String, String>? navData]) {
    CardInfoResponseData cardDetail = _cardDetailController.cardDetails;
    Get.toNamed<dynamic>(CompanyPageKeys.merchantNavigation, parameters: {
      "name": navData?['name'] ?? cardDetail.merchantName ?? '名片',
      "lat": navData?['lat'] ?? '0',
      "lng": navData?['lng'] ?? '0',
      "address": navData?['address'] ?? cardDetail.addr ?? ''
    });
  }

  /// 跳转每日海报
  void navDailyPoster() {
    Get.toNamed<dynamic>(CardPageKeys.dailyPoster,
        arguments: _cardDetailController.cardDetails.merchantCode);
  }

  /// 跳转企业群聊
  void navTeamIm() {
    Get.toNamed<void>(
      IMPageKeys.imChatDetail,
      arguments: IMChatDetailPageProps(
        id: _cardDetailController.cardDetails.userId ?? '',
        type: EMConversationType.Chat,
      ),
    );
  }

  /// 跳转直播间
  void navLiveRoom() {
    CardInfoResponseData cardDetail = _cardDetailController.cardDetails;
    Get.toNamed<void>(LivePageKeys.livePlay, parameters: {
      'id': cardDetail.liveId ?? '',
      // "url": cardDetail.recordingUrl ?? "",
      'userId': cardDetail.userId ?? '',
      'code': cardDetail.merchantCode ?? ''
    });
  }

  ///
  void navMyTeam() {
    Get.toNamed<dynamic>(
      CardPageKeys.selfTeam,
      arguments: SelfTeamPageProps(
        storeCode: _cardDetailController.cardDetails.merchantCode ?? '',
        userCode: _cardDetailController.cardDetails.userCode ?? '',
        merchantName: _cardDetailController.cardDetails.merchantName ?? '',
      ),
    );
  }

  ///
  void navColleagueAddressList() {
    Get.toNamed<dynamic>(CardPageKeys.colleagueAddress);
  }

  ///
  void navTakeClerk() {
    showCupertinoModalPopup<dynamic>(
      context: Get.context!,
      builder: (context) {
        return CupertinoActionSheet(
          actions: <Widget>[
            CupertinoActionSheetAction(
              onPressed: () => takeClerkByAlbum(context),
              child: Text('photo_by_album'.tr),
            ),
            CupertinoActionSheetAction(
              onPressed: () => takeClerkByTakePhone(context),
              child: Text('take_a_picture'.tr),
            ),
          ],
          cancelButton: CupertinoActionSheetAction(
            onPressed: () {
              Navigator.of(context).pop('cancel');
            },
            child: Text('cancel'.tr),
          ),
        );
      },
    );
  }

  /// 跳转qr
  void navClerkQr() {
    Get.toNamed<dynamic>(
      CardPageKeys.cardQrCode,
    );
  }

  /// 从相册中选择名片来识别
  Future<void> takeClerkByAlbum(BuildContext context) async {
    Navigator.of(context).pop();
    final List<AssetEntity>? assets = await AssetPicker.pickAssets(
      context,
      maxAssets: 1,
    );
    if (assets != null && assets.isNotEmpty) {
      uploadAliyun(assets[0]);
    }
  }

  /// 拍照来获取名片识别的信息 （临时名片）
  Future<void> takeClerkByTakePhone(BuildContext context) async {
    Navigator.of(context).pop();
    final AssetEntity? entity = await CameraPicker.pickFromCamera(
      context,
    );
    if (entity == null) return;
    uploadAliyun(entity);
  }

  ///
  void uploadAliyun(AssetEntity assets) async {
    final value = await assets.originFile;
    final loadingStatus = DSToast.show(
      type: DSToastType.loading,
      text: 'recognition'.tr,
    );
    AliyunController().upload(
      value!.path,
      AliyunListener(
        onError: (String uploadId, String error) {
          loadingStatus();
        },
        onProgress: (String uploadId, int done, int total) {},
        onSuccess: (String uploadId, String url, String objectKey) async {
          final _tempClerkResult = await getFilterClerkInfoByAliyun(url: url);
          loadingStatus();
          Get.toNamed<dynamic>(
            CardPageKeys.editTemporaryCard,
            arguments: EditTemporaryCardProps(
              type: tempPageType.add,
              itemByAliyun: _tempClerkResult,
              tempUrl: url,
            ),
          );
        },
        onCreate: (String uploadId) {},
      ),
    );
  }

  ///
  void navGoodsDetail() {
    final image =
        Commons.getGoodsImg(_currentProduct.value.fileJson ?? "").isEmpty
            ? ""
            : Commons.getGoodsImg(_currentProduct.value.fileJson ?? "")[0]
                .toString();
    Get.toNamed<dynamic>(GoodsPageKeys.goodsDetailsPage,
        parameters: {"code": _currentProduct.value.code ?? '', 'image': image});
  }

  /// 跳转名片详情
  void navSignIn() {
    Get.toNamed<dynamic>(CardPageKeys.signContext);
  }

  /// 切换企业详情
  /// 切换之后要初始化整个页面的数据
  void switchMerchant(String clerkId) async {
    if (clerkId == '') {
      return;
    }
    try {
      final _result = await getCardInfo(
        id: clerkId,
        loading: true,
      );
      if (_result != null) {
        _cardDetailController.cardDetails = _result;
      }
    } catch (error) {
      Logger().debug(
        'switchMerchant',
        error: error,
      );
    } finally {
      businessInitData();
    }
  }

  /// 初始化商务名片的所有数据
  void businessInitData() {
    iniData();
    _cardDetailController.initDate();
    _cardDetailController.initService();
    _cardDetailController.getMenuNames();
    newDSListController.silentRefresh();
    _cardDetailController.productSListController.silentRefresh();
  }

  /// 交换名片
  final _currentExchangeItem = 0.obs;

  ///
  int get currentExchangeItem => _currentExchangeItem.value;

  ///
  set currentExchangeItem(int value) {
    _currentExchangeItem(value);
  }

  ///
  final _exchangeList = <BusinessCardExchangeListEntity>[].obs;

  ///
  List<BusinessCardExchangeListEntity> get exchangeList => _exchangeList;

  ///
  set exchangeList(List<BusinessCardExchangeListEntity> value) {
    _exchangeList(value);
  }

  ///
  Future<void> getExchangeList() async {
    try {
      final _result = await getClerkListByMine();
      _exchangeList(_result);
    } catch (error) {
      Logger().debug('getExchangeList', error: error);
    }
  }

  /// 点击选择要交换的名片
  void handleExchangeItem(int index) {
    _currentExchangeItem(index);
  }

  /// 跳转申请名片列表
  void navPartnerSearch() {
    Get.toNamed<dynamic>(CardPageKeys.partnerSearch);
  }

  /// 确认提交要交换的名片
  void confirmExchangeClerk() async {
    try {
      final hisMerchantCode =
          _cardDetailController.cardDetails.merchantCode ?? '';
      final hisClerkId = _cardDetailController.cardDetails.clerkId ?? '';
      final hisUserId = _cardDetailController.cardDetails.userId ?? '';
      final clerkId = _exchangeList[_currentExchangeItem.value].clerkId ?? '';
      final merchantCode =
          _exchangeList[_currentExchangeItem.value].merchantCode ?? '';
      final userId = _exchangeList[_currentExchangeItem.value].userId ?? '';

      final _result = await updateExchangeClerkApply(
        hisMerchantCode: hisMerchantCode,
        hisClerkId: hisClerkId,
        hisUserId: hisUserId,
        clerkId: clerkId,
        merchantCode: merchantCode,
        userId: userId,
      );
      if (_result != null) {
        DSToast.show(text: '提出交换名片成功');
      }
    } catch (error) {
      Logger().debug('confirmExchangeClerk', error: error);
      DSToast.show(text: '交换名片异常，错误码404');
    }
  }

  /// 申请名片是否需要审核
  Future<void> getMenuNames() async {
    try {
      // 商家是否开启名片审核，1是不需要审核，2是需要审核
      CardInfoResponseData cardDetail = _cardDetailController.cardDetails;

      final _resultSort = await getMenuSort(
        merchantCode: cardDetail.merchantCode ?? '',
        type: 'clerk',
      );
      if (_resultSort != null && _resultSort.isNotEmpty) {
        for (final item in _resultSort) {
          if (item.code != null && item.code == "clerk.position.edit") {
            _switchAllowModifyValue(item.value == '1' ? true : false);
            break;
          }
        }
      }

      final _resultNeedReview = await getMenuName(
          merchantCode: cardDetail.merchantCode ?? '',
          type: 'applyClerkAudit',
          code: 'apply.clerk.audit');
      _switchAllowAuditValue(_resultNeedReview?.value == '1' ? true : false);
    } catch (error) {
      Logger().debug('getMenuName', error: error);
    } finally {}
  }

  ///
  Future<void> changeSwitchAllowModify(bool value, String type) async {
    try {
      CardInfoResponseData cardDetail = _cardDetailController.cardDetails;
      if (type == 'lookCard') {
        // 允许合伙人互看名片，1允许，0不允许
        final _resultLookCard = await postMerchantEditItem(
          value: value ? 1 : 0,
        );
        if (_resultLookCard) {
          DSToast.show(text: '修改成功');
          final merchantInfo = _userController.merchantInfo;
          merchantInfo.lookEachOther = value ? 1 : 0;
          _userController.merchantInfo = merchantInfo;
        } else {
          _switchAllowSeeValue(!value);
          DSToast.show(text: '修改失败');
        }
      } else if (type == 'config') {
        // 允许合伙人互看名片，1是不需要审核，0是需要审核
        final _resultModify = await postMerchantConfig(
          merchantCode: cardDetail.merchantCode ?? '',
          value: value ? 1 : 0,
        );
        if (_resultModify) {
          DSToast.show(text: '修改成功');
        } else {
          _switchAllowAuditValue(!value);
          DSToast.show(text: '修改失败');
        }
      } else if (type == 'modify') {
        // 允许合伙人修改职位名称，1允许，0不允许
        final _resultModify = await postMerchantConfigValueSet(
          merchantCode: cardDetail.merchantCode ?? '',
          value: value ? 1 : 0,
        );
        if (_resultModify) {
          DSToast.show(text: '修改成功');
        } else {
          _switchAllowModifyValue(!value);
          DSToast.show(text: '修改失败');
        }
      }
    } catch (error) {
      Logger().debug('changeSwitchAllowModify', error: error);
    } finally {}
  }

  ///
  void handleCardDetailsCommon() {
    CardInfoResponseData cardDetail = _cardDetailController.cardDetails;
    final role = cardDetail.role;
    final merchantCode = cardDetail.merchantCode;
    final title = "${cardDetail.merchantName}, 诚邀您的加入!";
    final image =
        cardDetail.merchantBgUrls != null ? cardDetail.merchantBgUrls![0] : "";

    CardDetailsCommonPage.inviteShow(
      data: InvitePartnersRequest(
        role: role,
        merchantCode: merchantCode,
        title: title,
        image: image,
      ),
    );
  }
}
