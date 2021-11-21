import 'package:com_weclubbing_vicpalm/commons/controllers/l10n_controller.dart';
import 'package:com_weclubbing_vicpalm/commons/controllers/screen_controller.dart';
import 'package:com_weclubbing_vicpalm/commons/controllers/theme_controller.dart';
import 'package:com_weclubbing_vicpalm/commons/l10n/l10n.dart';
import 'package:com_weclubbing_vicpalm/commons/network/network.dart';
import 'package:com_weclubbing_vicpalm/constants/env.dart';
import 'package:com_weclubbing_vicpalm/routes/app/controllers/app_controller.dart';
import 'package:get/get.dart' as get_x;

export 'package:get/get.dart';

/// 依赖
class GetX {
  /// 初始化
  GetX();

  /// 初始化依赖
  static Future<void> init() async {
    /// 环境依赖
    get_x.Get.put(Env(), permanent: true);

    /// 网络详情依赖
    get_x.Get.put(Network(), permanent: true);

    /// 设计稿适配
    get_x.Get.put(ScreenController(), permanent: true);

    /// 国际化依赖
    get_x.Get.put(L10nController(), permanent: true);
    get_x.Get.put(L10NTranslations(), permanent: true);

    /// 主题
    get_x.Get.put(ThemeController(), permanent: true);

    /// app 控制器依赖
    get_x.Get.put(AppController(), permanent: true);
  }
}
