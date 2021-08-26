part of 'aliyun_oss_uploader.dart';

/// 控制器
class AliyunOssUploaderController {
  /// 构造
  AliyunOssUploaderController() {
    listProvider = StateNotifierProvider<AliyunOssUploadList,
        List<AliyunOssUploadItemModel>>((ref) => AliyunOssUploadList([]));
    count = Provider<int>((ref) => ref.watch(listProvider).length);
    uploadedCount = Provider<int>(
        (ref) => ref.watch(listProvider).where((todo) => todo.uploaded).length);
    unUploadedCount = Provider<int>((ref) =>
        ref.watch(listProvider).where((todo) => !todo.uploaded).length);
    isAllUploaded = Provider<bool>((ref) {
      final _count = ref.watch(count);
      final _uploadedCount = ref.watch(uploadedCount);
      return _count > 0 && _count == _uploadedCount;
    });
    isEmpty = Provider<bool>((ref) {
      final _count = ref.watch(count);
      return _count == 0;
    });
  }

  ///
  late WidgetRef ref;

  /// 数据源
  late StateNotifierProvider<AliyunOssUploadList,
      List<AliyunOssUploadItemModel>> listProvider;

  /// 总数
  late Provider<int> count;

  /// 已上传总数
  late Provider<int> uploadedCount;

  /// 未上传总数
  late Provider<int> unUploadedCount;

  /// 是否全部已上传
  late Provider<bool> isAllUploaded;

  /// 是否空
  late Provider<bool> isEmpty;

  /// 显示添加选项
  void showActionSheet() {
    DebounceHelper.debounce(
      'AliyunOssUploader showActionSheet',
      () {
        DSActionSheet.show(
          cancelText: '取消',
          actions: const [
            DSActionSheetItem(name: '相册'),
            DSActionSheetItem(name: '拍照'),
          ],
          onSelect: (DSActionSheetItem actionSheetItem, int index) async {
            if (index < 0 || index > 1) {
              return;
            }
            PermissionState? _permission;
            try {
              _permission = await AssetPicker.permissionCheck();
            } catch (error, stackTrace) {
              Logger().debug(
                'showActionSheet permissionCheck',
                error: error,
                stackTrace: stackTrace,
              );
            }
            if (_permission == null) {
              return;
            }
            switch (_permission) {
              case PermissionState.notDetermined:
                return;
              case PermissionState.restricted:
                return;
              case PermissionState.denied:
                return;
              case PermissionState.authorized:
                break;
              case PermissionState.limited:
                break;
            }

            if (index == 0) {
              final _assets = await AssetPicker.pickAssets(Get.context!);
              if (_assets != null && _assets.isNotEmpty) {
                for (final _asset in _assets) {
                  await _asset.originFile.then((value) async {
                    if (value != null) {
                      ref
                          .watch(listProvider.notifier)
                          .add(AliyunOssUploadItemModel(
                            bucketName: 'bucketName',
                            objectKey: 'objectKey',
                            filePath: value.path,
                            fileType: AliyunOssUploadItemFileType.image,
                          ));
                    }
                  });
                }
              }
            }
            if (index == 1) {
              final _asset = await CameraPicker.pickFromCamera(Get.context!);
              if (_asset != null) {
                await _asset.originFile.then((value) async {
                  if (value != null) {
                    ref
                        .watch(listProvider.notifier)
                        .add(AliyunOssUploadItemModel(
                          bucketName: 'bucketName',
                          objectKey: 'objectKey',
                          filePath: value.path,
                          fileType: AliyunOssUploadItemFileType.image,
                        ));
                  }
                });
              }
            }
          },
        );
      },
    );
  }
}
