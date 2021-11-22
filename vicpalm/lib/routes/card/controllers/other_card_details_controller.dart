import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_mall_goods_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/business_service.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/card_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:weclubbing_design/widgets/list/list.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

/// 控制器
class OtherCardDetailsController extends GetxController
    with BusinessCardService, CardService {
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

  /// 初始化
  @override
  void onInit() {
    super.onInit();
  }

  /// 初始化数据
  void initDate() {
    getStatusByIsMind();
    getStatusByIsMindStore();
  }

  /// 初始化接口数据
  void initService() {
    getStatusInCheckFollow();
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

  /// 获取名片商城商品
  Future<DSListRequestNetworkResult<GetCardMallGoodsListResponseDataList>>
      getCardMallGoodsLists(int index) async {
    CardInfoResponseData itemData = CardInfoResponseData();
    if (info["params"] != null) {
      itemData = info["params"] as CardInfoResponseData;
    }

    if (itemData.merchantCode == null) {
      DSToast.show(text: '商品id为空!');
      return DSListRequestNetworkResult<GetCardMallGoodsListResponseDataList>(
        success: false,
      );
    }

    try {
      final result = await getCardMallGoodsList(
        storeCode: itemData.merchantCode!,
        index: index,
      );

      return DSListRequestNetworkResult<GetCardMallGoodsListResponseDataList>(
        data: result!.xList,
      );
    } catch (error, stackTrace) {
      Logger().debug(
        'getCardMallGoodsLists',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return DSListRequestNetworkResult<GetCardMallGoodsListResponseDataList>(
      noMore: true,
    );
  }
}
