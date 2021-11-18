import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/shopping_panel_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_mall_goods_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/card_service.dart';
import 'package:weclubbing_design/widgets/list/list.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

/// 控制器
class OtherCardDetailsController extends GetxController with CardService {
  /// 初始化
  OtherCardDetailsController();

  // final _shoppingPanelController = Get.find<ShoppingPanelController>();

  /// 路由参数
  final info = (Get.arguments as Map<String, dynamic>).obs;

  // /// 其他名片详情
  // final _otherCardDetails = CardDetailsResponseEntity().obs;
  //
  // /// 外界获取其他名片详情
  // CardDetailsResponseEntity get otherCardDetails => _otherCardDetails.value;
  //
  // /// 外界设置其他名片详情
  // set otherCardDetails(CardDetailsResponseEntity value) {
  //   _otherCardDetails(value);
  // }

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
  Future<CardInfoResponseData?> getCardDetails() async {
    if (info["params"].id == null) {
      return null;
    }

    getCardInfo(
      id: info["params"].id.toString(),
    ).then((value) {
      if (value != null) {
        _cardDetails(value);
        return value;
      }
    });

    // try {
    //   final result = await getOtherCardInfo(id: info["params"].id.toString());
    //
    //   if (info["params"].merchantCode != null) {
    //     /// 临时注释
    //     // await Get.find<ShoppingPanelController>().getCardMallGoodsLists(
    //     //   storeCode: info["params"].merchantCode.toString(),
    //     // );
    //     Get.put(ShoppingPanelController()).getCardMallGoodsLists(
    //       storeCode: info["params"].merchantCode.toString(),
    //     );
    //   }
    //
    //   if (result != null) {
    //     _otherCardDetails(result);
    //     return result;
    //   }
    // } catch (error, stackTrace) {
    //   Logger().debug(
    //     'getCardDetails',
    //     error: error,
    //     stackTrace: stackTrace,
    //   );
    // }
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
