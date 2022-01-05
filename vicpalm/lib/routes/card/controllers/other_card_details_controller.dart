import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/clerk_status_key.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_mall_goods_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/my_card/business_merchants_bind_clerk_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/business_service.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/card_service.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_news_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/services/company_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:weclubbing_design/widgets/list/list.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

/// 控制器
class OtherCardDetailsController extends GetxController
    with BusinessCardService, CardService, CompanyService {
  /// 初始化
  OtherCardDetailsController();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 路由参数
  final info = (Get.arguments as Map<String, dynamic>).obs;

  /// 名片详情
  final _cardDetails = CardInfoResponseData().obs;

  /// 获取名片详情
  CardInfoResponseData get cardDetails => _cardDetails.value;

  /// 设置名片详情
  set cardDetails(CardInfoResponseData value) {
    _cardDetails(value);
  }

  /// 获取前10名浏览数据
  final _browseRecord = <GetBrowseByClerkIdResponseData>[].obs;

  /// 获取获取前10名浏览数据
  List<GetBrowseByClerkIdResponseData> get browseRecord => _browseRecord;

  /// 设置获取前10名浏览数据
  set browseRecord(List<GetBrowseByClerkIdResponseData> value) {
    _browseRecord(value);
  }

  /// 是否显示我的名片
  final _isShowMyCard = true.obs;

  ///
  bool get isShowMyCard => _isShowMyCard.value;

  ///
  set isShowMyCard(bool value) {
    _isShowMyCard(value);
  }

  /// 是否是自己的名片
  final _isMind = false.obs;

  ///
  bool get isMind => _isMind.value;

  ///
  set isMind(bool value) {
    _isMind(value);
  }

  /// 自己是否是该名片的老大
  final _isMindStore = false.obs;

  ///
  bool get isMindStore => _isMindStore.value;

  ///
  set isMindStore(bool value) {
    _isMindStore(value);
  }

  /// 是否显示商品item
  final _isShowMerchandiseItem = true.obs;

  ///
  bool get isShowMerchandiseItem => _isShowMerchandiseItem.value;

  ///
  set isShowMerchandiseItem(bool value) {
    _isShowMerchandiseItem(value);
  }

  /// 是否已经收藏
  final _isFollow = false.obs;

  ///
  bool get isFollow => _isFollow.value;

  ///
  set isFollow(bool value) {
    _isFollow(value);
  }

  /// 商品列表自定义名称
  final _productName = '商品列表'.obs;

  ///
  String get productName => _productName.value;

  ///
  set productName(String value) {
    _productName(value);
  }

  /// 商品列表控制器
  final productSListController =
      DSListController<GetCardMallGoodsListResponseDataList>();

  /// 菜单栏是在正在加载中
  final _isLoadingInMenu = true.obs;

  ///
  bool get isLoadingInMenu => _isLoadingInMenu.value;

  ///
  set isLoadingInMenu(bool value) {
    _isLoadingInMenu(value);
  }

  /// 动态列表菜单名称
  final _newName = '动态列表'.obs;

  ///
  String get newName => _newName.value;

  ///
  set newName(String value) {
    _newName(value);
  }

  /// 0 商品列表在左， 1 动态在左
  final _menuSort = '0'.obs;

  ///
  String get menuSort => _menuSort.value;

  ///
  set menuSort(String value) {
    _menuSort(value);
  }

  ///
  final _clerkStatusText = ''.obs;

  ///
  String get clerkStatusText => _clerkStatusText.value;

  ///
  set clerkStatusText(String value) {
    _clerkStatusText(value);
  }

  /// 搜索关键字
  final _keyword = ''.obs;

  ///
  String get keyword => _keyword.value;

  ///
  set keyword(String value) {
    _keyword(value);
  }

  /// 动态菜单列表
  final _newsTypeList = <CompanyNewsType>[].obs;

  ///
  List<CompanyNewsType> get newsTypeList => _newsTypeList;

  ///
  set newsTypeList(List<CompanyNewsType> value) {
    _newsTypeList(value);
  }

  /// 当前选择动态类型
  final _curNewsType = ''.obs;

  ///
  String get curNewsType => _curNewsType.value;

  ///
  set curNewsType(String value) {
    _curNewsType(value);
  }

  /// 最新的选择的名片签名
  final _signContextLast = ''.obs;

  ///
  String get signContextLast => _signContextLast.value;

  ///
  set signContextLast(String value) {
    _signContextLast(value);
  }

  ///
  final _signContextSelfTableId = '0'.obs;

  ///
  String get signContextSelfTableId => _signContextSelfTableId.value;

  ///
  set signContextSelfTableId(String value) {
    _signContextSelfTableId(value);
  }

  /// 菜单
  static final _keyByMenu = GlobalKey().obs;

  ///
  GlobalKey get keyByMenu => _keyByMenu.value;

  ///
  set keyByMenu(GlobalKey value) {
    _keyByMenu(value);
  }

  /// 滑动构造函数实例化
  final scrollController = ScrollController();

  /// 邀请icon颜色
  final _iconColorByInvite = <String, int>{
    'bgColor': 0xFF5ABDFF,
    'fontColor': 0xfff0ffff,
  }.obs;

  ///
  Map<String, int> get iconColorByInvite => _iconColorByInvite;

  ///
  set iconColorByInvite(Map<String, int> value) {
    _iconColorByInvite(value);
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
  }

  /// 初始化数据
  void initDate() {
    getStatusByClerk();
    getStatusByIsMind();
    getStatusByIsMindStore();
  }

  /// 初始化接口数据
  void initService() {
    getStatusInCheckFollow();
    getMerchantListBindClerk();
  }

  /// 获取当前收藏的状态
  void getStatusInCheckFollow() async {
    if (!hasAuthCheckFollow()) return;
    final String clerkId = _cardDetails.value.clerkId ?? '';
    try {
      final _result = await checkFollow(clerkId: clerkId);
      if (!_result) {
        addFollow();
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'checkFollow',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 获取商品列表数据
  Future<DSListRequestNetworkResult<GetCardMallGoodsListResponseDataList>>
      getProduct(int index) async {
    List<GetCardMallGoodsListResponseDataList>? result;
    try {
      result = await getPrivateProducts(
        pageIndex: index,
        storeCode: _cardDetails.value.merchantCode ?? '',
        keyword: _keyword.value,
      );
    } catch (error) {
      Logger().debug('getProduct', error: error);
    }

    return DSListRequestNetworkResult<GetCardMallGoodsListResponseDataList>(
      data: result,
      noMore: result == null || result.isEmpty,
    );
  }

  ///
  final _newsList = <CompanyNewsList>[].obs;

  ///
  List<CompanyNewsList> get newsList => _newsList;

  ///
  set newsList(List<CompanyNewsList> value) {
    _newsList(value);
  }

  /// 获取动态列表数据
  Future<DSListRequestNetworkResult<CompanyNewsList>> getNewsListApi(
      int index) async {
    List<CompanyNewsList>? result;
    try {
      result = await getNewsList(
        index: index,
        merchantCode: _cardDetails.value.merchantCode ?? '',
        type: _curNewsType.value,
      );
      _newsList.addAll(result ?? <CompanyNewsList>[]);
    } catch (error) {
      Logger().debug('getProduct', error: error);
    }

    return DSListRequestNetworkResult<CompanyNewsList>(
        data: result, noMore: result == null || result.isEmpty);
  }

  /// 收藏
  Future<void> addFollow() async {
    final String clerkId = _cardDetails.value.clerkId ?? '';
    final _addResult = await addFollowStatus(
        clerkId: clerkId,
        merchantCode: _cardDetails.value.merchantCode ?? '',
        userId: _userController.userId ?? '');
    if (_addResult) {
      _isFollow(true);
      DSToast.show(text: '收藏成功！');
    }
  }

  /// 获取菜单名片顺序
  Future<void> getMenuNames() async {
    try {
      final merchantCode = _cardDetails.value.merchantCode ?? '';
      final _resultSort = await getMenuSort(
          merchantCode: merchantCode,
          type: 'merchantIndexCard',
          code: 'merchant.index.card');
      _menuSort(_resultSort?.first.value ?? '0');

      final _resultProductName = await getMenuName(
          merchantCode: merchantCode,
          type: 'clerkProductName',
          code: 'clerk.product.name');
      _productName(_resultProductName?.value ?? '商品列表');

      final _resultNewsName = await getMenuName(
          merchantCode: merchantCode,
          type: 'clerkNewsName',
          code: 'clerk.news.name');
      _newName(_resultNewsName?.value ?? '动态列表');
    } catch (error) {
      Logger().debug('getMenuName', error: error);
    } finally {
      _isLoadingInMenu(false);
    }
  }

  /// 获取动态类别列表
  Future<void> getNewsTypeList() async {
    try {
      final _resultNewsTags = await getCompanyNewsTypeList(
          merchantCode: _cardDetails.value.merchantCode ?? '', hidden: 1);
      if (_resultNewsTags != null && _resultNewsTags.isDataValid) {
        final _newsTags = _resultNewsTags.data;
        _newsTypeList(_newsTags);

        final List<GlobalKey> _key =
            List.generate(_newsTags!.length, (index) => GlobalKey());
      }
    } catch (error) {
      Logger().debug('getNewsTypeList', error: error);
    }
  }

  /// 获取最新的名片签名
  Future<void> getSignLast() async {
    try {
      final _result =
          await getLastSignContext(clerkId: _cardDetails.value.clerkId ?? '');
      if (_result != null && _result.content != null) {
        _signContextLast(_result.content);
        _signContextSelfTableId(_result.selfTableId);
      } else {
        _signContextLast(signContextDefault());
        _signContextSelfTableId('0');
      }
    } catch (error) {
      Logger().debug('getSignLast', error: error);
    }
  }

  /// 默认模版
  String signContextDefault() {
    CardInfoResponseData cardDetails = _cardDetails.value;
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

  /// 手操 收藏
  void handleFollow() async {
    try {
      if (_isFollow.value) {
        final String clerkId = _cardDetails.value.clerkId ?? '';
        final _result = await deleteFollowStatus(clerkId: clerkId);
        if (_result) {
          DSToast.show(text: '收藏失败！');
        }
      } else {
        addFollow();
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'handleFollow',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 是否有权限获取当前收藏名片的状态
  bool hasAuthCheckFollow() {
    bool tempHasAuth = (_userController.userId != cardDetails.userId) &&
        cardDetails.status == 1 &&
        cardDetails.merchantStatus != '0';
    return tempHasAuth;
  }

  /// 获取当前名片的状态
  void getStatusByClerk() {
    String tempStatusText = ClerkStatusText.ojbk;
    String? merchantStatus = _cardDetails.value.merchantStatus;
    int? clerkStatus = _cardDetails.value.status;
    if (_cardDetails.value.merchantCode == 'temporary') {
      tempStatusText = ClerkStatusText.temporary;
    }
    if (merchantStatus != null) {
      if (merchantStatus == '-1') {
        tempStatusText = ClerkStatusText.waitPay;
      } else if (merchantStatus == '0') {
        tempStatusText = ClerkStatusText.noStatusInMerchant;
      } else if (merchantStatus == '2') {
        tempStatusText = ClerkStatusText.auditInMerchant;
      } else if (merchantStatus == '3') {
        tempStatusText = ClerkStatusText.pastInMerchant;
      } else if (merchantStatus == '4') {
        tempStatusText = ClerkStatusText.rejectInMerchant;
      }
    } else if (clerkStatus != null) {
      if (clerkStatus == 0) {
        tempStatusText = ClerkStatusText.noStatus;
      } else if (clerkStatus == 2) {
        tempStatusText = ClerkStatusText.audit;
      }
    }
    _clerkStatusText(tempStatusText);
  }

  /// 获取是否是自己的名片
  void getStatusByIsMind() {
    bool tempIsMind = _userController.userId == _cardDetails.value.userId;
    _isMind(tempIsMind);
  }

  /// 获取是否是自己企业的名片
  void getStatusByIsMindStore() {
    bool tempIsMind = _cardDetails.value.merchantCode ==
        (_userController.userInfo.merchantCode ?? '');
    _isMindStore(tempIsMind);
  }

  /// 获取前十名浏览人数
  Future<List<GetBrowseByClerkIdResponseData>?> getBrowseByClerkIds() async {
    if (info["params"].id == null) {
      return null;
    }

    getBrowseByClerkId(
      id: info["params"].id.toString(),
      loading: false,
    ).then((value) {
      if (value != null) {
        _browseRecord(value);
        return value;
      }
    });
  }

  /// 管理企业列表数据
  final _merchantListBindClerk = <BusinessMerchantsBindClerkList>[].obs;

  ///
  List<BusinessMerchantsBindClerkList> get merchantListBindClerk =>
      _merchantListBindClerk;

  ///
  set merchantListBindClerk(List<BusinessMerchantsBindClerkList> value) {
    _merchantListBindClerk(value);
  }

  /// 获取管理企业的列表数据
  Future<void> getMerchantListBindClerk() async {
    try {
      final _result = await getMerchantBindClerkList(
        merchantCode: _cardDetails.value.merchantCode ?? '',
        userId: _cardDetails.value.userId ?? '',
      );
      _merchantListBindClerk(_result);
    } catch (error, stackTrace) {
      Logger().debug(
        'getMerchantListBindClerk',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }
}
