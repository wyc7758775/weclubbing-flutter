import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_my_card_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_other_card_info_response_entity.dart';

/// 控制器
class VideoController extends GetxController {
  /// 初始化
  VideoController();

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
  Future<void> init() async {}
}
