import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/shopping_panel_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_mall_goods_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_my_card_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/card_service.dart';
import 'package:weclubbing_design/widgets/list/list.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

/// 控制器
class OtherCardDetailsController extends GetxController with CardService {
  /// 初始化
  OtherCardDetailsController();

  // final _shoppingPanelController = Get.find<ShoppingPanelController>();

  /// 路由参数
  final info = (Get.arguments as GetMyCardResponseData).obs;

  /// 其他名片详情
  final _otherCardDetails = CardDetailsResponseEntity().obs;

  /// 外界获取其他名片详情
  CardDetailsResponseEntity get otherCardDetails => _otherCardDetails.value;

  /// 外界设置其他名片详情
  set otherCardDetails(CardDetailsResponseEntity value) {
    _otherCardDetails(value);
  }

  /// 是否显示我的名片
  final _isShowMyCard = true.obs;

  ///
  bool get isShowMyCard => _isShowMyCard.value;

  ///
  set isShowMyCard(bool value) {
    _isShowMyCard(value);
  }

  /// 是否显示商品item
  final _isShowMerchandiseItem = true.obs;

  ///
  bool get isShowMerchandiseItem => _isShowMerchandiseItem.value;

  ///
  set isShowMerchandiseItem(bool value) {
    _isShowMerchandiseItem(value);
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {
    // getCardDetails();
  }

  /// 获取名片详情
  Future<void> getCardDetails() async {
    if (info.value.id == null) {
      return;
    }
    try {
      final result = await getOtherCardInfo(id: info.value.id!);

      if (info.value.merchantCode != null) {
        await Get.find<ShoppingPanelController>().getCardMallGoodsLists(
          storeCode: info.value.merchantCode,
        );
      }

      if (result != null) {
        _otherCardDetails(result);
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getCardLives',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 获取名片商城商品
  Future<DSListRequestNetworkResult<GetCardMallGoodsListResponseDataList>>
      getCardMallGoodsLists(int index) async {
    if (info.value.merchantCode == null) {
      DSToast.show(text: '商品id为空!');
      return DSListRequestNetworkResult<GetCardMallGoodsListResponseDataList>(
        success: false,
      );
    }

    try {
      final result = await getCardMallGoodsList(
        storeCode: info.value.merchantCode!,
        page: index.toString(),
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
