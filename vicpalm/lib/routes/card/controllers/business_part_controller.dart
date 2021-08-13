import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:flutter_plugin_record/const/response.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';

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

  // /// 图片
  // final _bgImgList = <AssetEntity>[].obs;
  //
  // ///
  // List<AssetEntity> get bgImgList => _bgImgList;
  //
  // ///
  // set bgImgList(List<AssetEntity> value) {
  //   _bgImgList(value);
  // }

  /// 录音文件详细信息
  final _fileData = RecordResponse().obs;

  ///
  RecordResponse get fileData => _fileData.value;

  ///
  set fileData(RecordResponse value) {
    _fileData(value);
  }

  /// 是否在播放语音
  final _isPlay = false.obs;

  ///
  bool get isPlay => _isPlay.value;

  ///
  set isPlay(bool value) {
    _isPlay(value);
  }
}
