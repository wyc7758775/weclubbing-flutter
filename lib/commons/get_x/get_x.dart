import 'package:get/get.dart' as get_x;

import 'package:weclubbing/commons/controllers/l10n_controller.dart';
import 'package:weclubbing/commons/controllers/screen_controller.dart';
import 'package:weclubbing/commons/controllers/theme_controller.dart';
import 'package:weclubbing/commons/l10n/l10n.dart';
import 'package:weclubbing/commons/network/network_info.dart';

import 'package:weclubbing/constants/env.dart';

import 'package:weclubbing/routes/app/controllers/app_controller.dart';

export 'package:get/get.dart';

/// 依赖
class GetX {
  /// 初始化
  GetX();

  /// 初始化依赖
  static Future<void> init() async {
    /// 环境依赖
    get_x.Get.put(Env());

    /// 设计稿适配
    get_x.Get.put(ScreenController());

    /// 国际化依赖
    get_x.Get.put(L10nController());
    get_x.Get.put(L10NTranslations());

    /// 主题依赖
    get_x.Get.put(ThemeController());

    /// 网络详情依赖
    get_x.Get.put(NetworkInfo());

    /// app控制器依赖
    final appController = AppController();
    get_x.Get.put(appController);
  }
}
