import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_mall_goods_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/card_service.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';

/// 控制器
class ShoppingPanelController extends GetxController with CardService {
  /// 初始化
  ShoppingPanelController();

  final _otherCardDetailsController = Get.find<OtherCardDetailsController>();

  /// 刷新控制器
  EasyRefreshController easyRefreshController = EasyRefreshController();

  /// 名片商城列表
  final _cardMallGoodsList = <GetCardMallGoodsListResponseDataList>[].obs;

  ///
  List<GetCardMallGoodsListResponseDataList> get cardMallGoodsList =>
      _cardMallGoodsList;

  ///
  set cardMallGoodsList(List<GetCardMallGoodsListResponseDataList> value) {
    _cardMallGoodsList(value);
  }

  /// 页码
  final _page = 1.obs;

  /// 页码
  int get page => _page.value;

  /// 页码
  set page(int value) {
    _page(value);
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {
    getCardMallGoodsLists();
  }

  /// 获取数据
  Future<void> getData() async {
    CardInfoResponseData itemData = CardInfoResponseData();
    if (_otherCardDetailsController.info["params"] != null) {
      itemData =
          _otherCardDetailsController.info["params"] as CardInfoResponseData;
    }
    if (itemData.merchantCode != null) {
      await getCardMallGoodsLists(
        storeCode: itemData.merchantCode,
        index: page.toString(),
      );
    }
  }

  /// 获取名片商城商品
  Future<void> getCardMallGoodsLists({
    String? storeCode,
    String? index = "1",
  }) async {
    if (storeCode == null) {
      return;
    }

    try {
      final result = await getCardMallGoodsList(
        storeCode: storeCode,
        page: index.toString(),
        loading: false,
      );
      if (index == "1") {
        _cardMallGoodsList.clear();
      }

      if (result != null && (result.xList ?? []).isNotEmpty) {
        _cardMallGoodsList.addAll(result.xList!);
      }

      if (result?.count == _cardMallGoodsList.length) {
        easyRefreshController.finishLoad(noMore: true);
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getCardMallGoodsLists',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }
}
