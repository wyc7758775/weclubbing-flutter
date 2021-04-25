import 'package:weclubbing/constants/app_config.dart';
import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/commons/screen/screen.dart';

/// 控制器
class ScreenController extends GetxController {
  /// 初始化
  ScreenController();

  /// 设计稿尺寸
  late ScreenDesignSize _screenDesignSize;

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化
  Future<void> init() async {
    _screenDesignSize = AppConfig.screenDesignSize;
    screenSize(_screenDesignSize);
  }

  /// 设计稿尺寸
  final screenSize = const ScreenDesignSize().obs; // const Size(414, 896).obs;

  /// 刷新
  Future<void> flush() async {
    screenSize(
      const ScreenDesignSize().merge(_screenDesignSize),
    );
  }
}
