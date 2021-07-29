import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

/// 控制器
class BusinessPartController extends GetxController {
  /// 初始化
  BusinessPartController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {}

  /// 个性签名
  final _signature = "".obs;

  /// 外界获取个性签名
  String get signature => _signature.value;

  /// 外界设置个性签名
  set signature(String value) {
    _signature(value);
  }

  /// 视频文件oss url
  final _videoFileOssUrl = "".obs;

  /// 外界获取视频文件oss url
  String get videoFileOssUrl => _videoFileOssUrl.value;

  /// 外界设置视频文件oss url
  set videoFileOssUrl(String value) {
    _videoFileOssUrl(value);
  }

  /// 视频介绍
  final _videoIntroduction = "".obs;

  /// 外界获取视频介绍
  String get videoIntroduction => _videoIntroduction.value;

  /// 外界设置视频介绍
  set videoIntroduction(String value) {
    _videoIntroduction(value);
  }
}
