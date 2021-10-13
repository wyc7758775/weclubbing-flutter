part of 'aliyun_oss_uploader.dart';

/// 控制器 hook
AliyunOssUploaderController useAliyunOssUploaderController(
    BuildContext context) {
  return use(const _AliyunOssUploaderControllerTimeAlive());
}

class _AliyunOssUploaderControllerTimeAlive
    extends Hook<AliyunOssUploaderController> {
  const _AliyunOssUploaderControllerTimeAlive();

  @override
  _AliyunOssUploaderControllerTimeAliveState createState() =>
      _AliyunOssUploaderControllerTimeAliveState();
}

class _AliyunOssUploaderControllerTimeAliveState extends HookState<
    AliyunOssUploaderController, _AliyunOssUploaderControllerTimeAlive> {
  final _tag = _uuid.v4();

  AliyunOssUploaderController? _controller;

  @override
  void initHook() {
    super.initHook();
    _controller ??= Get.put<AliyunOssUploaderController>(
      AliyunOssUploaderController(),
      tag: _tag,
    );
  }

  @override
  AliyunOssUploaderController build(BuildContext context) => _controller!;

  @override
  void dispose() {
    super.dispose();
    _controller?.dispose();
    _controller = null;
    Get.delete<AliyunOssUploaderController>(tag: _tag);
  }

  @override
  String get debugLabel => 'useAliyunOssUploaderController_$_tag';
}
