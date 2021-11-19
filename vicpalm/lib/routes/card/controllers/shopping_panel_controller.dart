import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/address_book/get_temporary_clerk_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_mall_goods_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/card_service.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class ShoppingPanelController extends GetxController with CardService {
  /// 初始化
  ShoppingPanelController();

  final _cardDetailsController = Get.find<OtherCardDetailsController>();

  /// 列表控制器
  final refreshController =
      DSListController<GetCardMallGoodsListResponseDataList>();

  /// 名片商城列表
  final _cardMallGoodsList = <GetCardMallGoodsListResponseDataList>[].obs;

  ///
  List<GetCardMallGoodsListResponseDataList> get cardMallGoodsList =>
      _cardMallGoodsList;

  ///
  set cardMallGoodsList(List<GetCardMallGoodsListResponseDataList> value) {
    _cardMallGoodsList(value);
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {}

  /// 获取我的名片收藏列表
  Future<DSListRequestNetworkResult<GetCardMallGoodsListResponseDataList>>
      getCardMallList(int page) async {
    CardInfoResponseData itemData = CardInfoResponseData();
    if (_cardDetailsController.info["params"] != null) {
      itemData = _cardDetailsController.info["params"] as CardInfoResponseData;
    }

    if ((itemData.merchantCode ?? "").isEmpty) {
      return DSListRequestNetworkResult(
        noMore: true,
        data: [],
      );
    }

    final _result = await getCardMallGoodsList(
      storeCode: itemData.merchantCode!,
      index: page,
      loading: false,
    );

    if (_result != null) {
      if (page == 1) {
        _cardMallGoodsList.addAll(_result.xList!);
      }
      return DSListRequestNetworkResult(
        noMore: (_result.xList ?? []).isEmpty,
        data: _result.xList,
      );
    }

    return DSListRequestNetworkResult(
      noMore: true,
      data: [],
    );
  }
}
