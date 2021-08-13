import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_part_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/choose_card_template_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/edit_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/festival_part_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/placard_part_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/video_part_controller.dart';

/// 绑定类
/// https://github.com/jonataslaw/getx/blob/master/documentation/zh_CN/dependency_management.md
class EditCardBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    /// 选择模板控制器
    Get.lazyPut<ChooseCardTemplateController>(
        () => ChooseCardTemplateController());

    /// 名片编辑控制器
    Get.lazyPut<EditCardController>(() => EditCardController());

    /// 商务名片部分控制器
    Get.lazyPut<BusinessPartController>(() => BusinessPartController());

    /// 贺卡名片部分控制器
    Get.lazyPut<FestivalPartController>(() => FestivalPartController());

    /// 海报名片部分控制器
    Get.lazyPut<PlacardPartController>(() => PlacardPartController());

    /// 视频名片部分控制器
    Get.lazyPut<VideoPartController>(() => VideoPartController());
  }
}
