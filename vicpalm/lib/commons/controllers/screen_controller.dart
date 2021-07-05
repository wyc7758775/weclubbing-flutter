import 'package:screen_adapter/screen_adapter.dart';

import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

/// 屏幕适配控制器
class ScreenController extends GetxController {
  /// 构造
  ScreenController();

  /// 设计稿尺寸
  late ScreenAdapterDesignSize _screenAdapterDesignSize;

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化
  Future<void> init() async {
    // 从配置项获取设计稿尺寸
    _screenAdapterDesignSize = AppConfig.screenAdapterDesignSize;
    // 更新
    screenAdapterDesignSize(_screenAdapterDesignSize);
  }

  /// 设计稿尺寸
  final screenAdapterDesignSize =
      const ScreenAdapterDesignSize().obs; // const Size(414, 896).obs;

  /// 刷新
  Future<void> flush() async {
    screenAdapterDesignSize(
      const ScreenAdapterDesignSize().merge(_screenAdapterDesignSize),
    );
  }
}
