import 'package:aliyun_oss/aliyun_oss.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/widgets/uploader/aliyun_oss_uploader.dart';
import 'package:flutter_plugin_record/const/response.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';

/// 控制器
class BusinessPartController extends GetxController {
  /// 初始化
  BusinessPartController();

  /// 阿里云控制器
  late AliyunOssUploaderController _aliyunOssUploaderController;

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {
    _aliyunOssUploaderController = AliyunOssUploaderController(
      onAliyunUploadSuccess: (success) {
        if (success.url != null) {}
      },
      onAliyunUploading: (value) {},
    );
    AliyunOssUpload().addUploadListener(_aliyunOssUploaderController);
  }

  /// -------
  /// 属性
  /// ------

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

  /// 获取是否在播放语音
  bool get isPlay => _isPlay.value;

  /// 设置是否在播放语音
  set isPlay(bool value) {
    _isPlay(value);
  }

  /// 振幅
  final _amplitude = "".obs;

  ///
  String get amplitude => _amplitude.value;

  ///
  set amplitude(String value) {
    _amplitude(value);
  }

  /// 处理阿里云上传
  Future<void> handleOssUpload() async {}

  @override
  void dispose() {
    AliyunOssUpload().removeUploadListener(_aliyunOssUploaderController);
    _aliyunOssUploaderController.dispose();
    super.dispose();
  }
}
