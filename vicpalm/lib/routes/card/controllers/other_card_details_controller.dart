import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_my_card_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_other_card_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/card_service.dart';

/// 控制器
class OtherCardDetailsController extends GetxController with CardService {
  /// 初始化
  OtherCardDetailsController();

  /// 路由参数
  final info = (Get.arguments as GetMyCardResponseData).obs;

  /// 其他名片详情
  final _otherCardDetails = GetOtherCardInfoResponseData().obs;

  /// 外界获取其他名片详情
  GetOtherCardInfoResponseData get otherCardDetails => _otherCardDetails.value;

  /// 外界设置其他名片详情
  set otherCardDetails(GetOtherCardInfoResponseData value) {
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

  ///
  Future<void> getBrowseByClerkIds() async {}
}
