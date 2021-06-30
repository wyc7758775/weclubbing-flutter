import 'package:get/get.dart' as get_x;

import 'package:com_weclubbing_vicpalm/commons/controllers/l10n_controller.dart';
import 'package:com_weclubbing_vicpalm/commons/controllers/screen_controller.dart';
// import '../../../deps/weclubbing_design/lib/controllers/theme_controller.dart';
import 'package:com_weclubbing_vicpalm/commons/l10n/l10n.dart';
import 'package:com_weclubbing_vicpalm/commons/network/network.dart';

import 'package:com_weclubbing_vicpalm/constants/env.dart';

import 'package:com_weclubbing_vicpalm/routes/app/controllers/app_controller.dart';

export 'package:get/get.dart';

/// 依赖
class GetX {
  /// 初始化
  GetX();

  /// 初始化依赖
  static Future<void> init() async {
    /// 环境依赖
    get_x.Get.put(Env());

    /// 网络详情依赖
    get_x.Get.put(Network());

    /// 设计稿适配
    get_x.Get.put(ScreenController());

    /// 国际化依赖
    get_x.Get.put(L10nController());
    get_x.Get.put(L10NTranslations());

    /// 主题依赖
    // get_x.Get.put(ThemeController());

    /// app 控制器依赖
    get_x.Get.put(AppController());
  }
}
