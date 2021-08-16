import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/goods_play_type.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/services/goods_manage_service.dart';

///
class GoodsPlayTypeSelectControler extends GetxController
    with GoodsManageService {
  /// 构造函数初始化
  GoodsPlayTypeSelectControler();

  ///
  final Map<String, String> titles = {
    'orginal': GoodsManageCopywriting.orginalText,
    'universalRebate': GoodsManageCopywriting.universalRebateText,
    'inreward': GoodsManageCopywriting.inrewardText
  };

  ///
  final Map<String, String> subNames = {
    'orginal': GoodsManageCopywriting.originalSubhead,
    'universalRebate': GoodsManageCopywriting.universalRebateSubhead,
    'inreward': GoodsManageCopywriting.inrewardSubhead
  };

  ///
  final Map<String, String> tags = {
    'orginal': GoodsManageCopywriting.publicDomainTraffic,
    'universalRebate': GoodsManageCopywriting.publicDomainTraffic,
    'inreward': '${GoodsManageCopywriting.privateTraffic}+直播'
  };

  ///
  final Map<String, Object> tagsColors = {
    'orginal': DSColors.black6,
    'universalRebate': DSColors.black6,
    'inreward': DSColors.color_FF6300
  };

  ///
  final Map<String, Object> titleColors = {
    'orginal': DSColors.color_F8CA93,
    'universalRebate': DSColors.blue,
    'inreward': DSColors.color_FF6300
  };

  /// 方法初始化
  @override
  void onInit() {
    super.onInit();
  }

  /// 路由跳转
  void navRoutes(String key) {
    Get.toNamed<dynamic>(GoodsManagePageKeys.goodsForm,
        parameters: {'goodsPlayType': key});
  }
}
