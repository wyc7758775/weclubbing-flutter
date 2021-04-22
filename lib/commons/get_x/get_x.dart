import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' as get_x;
import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:weclubbing/commons/api_client/api_client.dart';
import 'package:weclubbing/commons/api_client/api_dio.dart';
import 'package:weclubbing/commons/controllers/l10n_controller.dart';
import 'package:weclubbing/commons/controllers/screen_controller.dart';
import 'package:weclubbing/commons/controllers/theme_controller.dart';
import 'package:weclubbing/commons/l10n/l10n.dart';
import 'package:weclubbing/commons/m_logger/m_logger.dart';
import 'package:weclubbing/commons/network/network_info.dart';
import 'package:weclubbing/commons/sp/sp.dart';

import 'package:weclubbing/constants/env.dart';

import 'package:weclubbing/routes/app/controllers/app_controller.dart';
import 'package:weclubbing/routes/app/repositories/app_repository.dart';

export 'package:get/get.dart';

/// 依赖
class GetX {
  /// 初始化
  GetX();

  /// 初始化依赖
  static Future<void> init() async {
    /// 环境依赖
    get_x.Get.put(Env());

    /// 日志依赖
    get_x.Get.put(MLogger(Logger(
      printer: PrettyPrinter(),
    )));

    /// 缓存依赖
    final _sp = SP(await SharedPreferences.getInstance());
    get_x.Get.put(_sp);

    /// 设计稿适配
    get_x.Get.put(ScreenController(const Size(375, 667)));

    /// 国际化依赖
    get_x.Get.put(L10nController(_sp.sp));
    get_x.Get.put(L10NTranslations());

    /// 主题依赖
    get_x.Get.put(ThemeController(_sp.sp));

    /// 网络详情依赖
    get_x.Get.put(NetworkInfo());

    /// 网络请求依赖
    final _apiDio = ApiDio(Dio());
    get_x.Get.put(_apiDio);

    /// app控制器依赖
    final appController = AppController(AppRepository(_apiDio.dio), _sp.sp);
    get_x.Get.put(appController);

    /// api客户端依赖
    final _apiClient = ApiClient(_apiDio.dio);
    get_x.Get.put(_apiClient);
  }
}
