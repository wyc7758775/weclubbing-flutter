import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:riverpod/riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

part 'aliyun_oss_uploader_controller.dart';

part 'aliyun_oss_uploader_item.dart';

part 'aliyun_oss_uploader_model.dart';

///
enum AliyunOssUploadItemFileType {
  ///
  image,

  ///
  video,

  ///
  audio,

  ///
  other,
}

/// 阿里云选择上传
class AliyunOssUploader extends HookConsumerWidget {
  static final _defaultController = AliyunOssUploaderController();

  ///
  const AliyunOssUploader({
    Key? key,
    this.controller,
  }) : super(key: key);

  /// 控制器
  final AliyunOssUploaderController? controller;

  AliyunOssUploaderController get _controller =>
      controller ?? _defaultController;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    _controller.ref = ref;
    final _list = ref.watch(_controller.listProvider);
    print(_list.length);

    return AliyunOssUploaderScope(
      parent: this,
      child: DSUploader(
        props: DSUploaderProps(
          value: [
            for (var _item in _list)
              DSUploaderItem(
                url: _item.remoteUrl,
                path: _item.filePath,
                isAudio: _item.fileType == AliyunOssUploadItemFileType.audio,
                isVideo: _item.fileType == AliyunOssUploadItemFileType.video,
                status: _item.uploaded
                    ? DSUploaderStatus.done
                    : DSUploaderStatus.uploading,
                progress: _item.uploadProgress,
                wrapperBuilder: (context, child) => ProviderScope(
                  overrides: [
                    _itemTemp.overrideWithValue(_item),
                  ],
                  child: child,
                ),
              ),
            // _getAddButton(),
          ],
          onChoice: _controller.showActionSheet,
          // onDelete: () {},
          // onPreview: () {},
        ),
      ),
    );
  }
}

/// 作用域
class AliyunOssUploaderScope extends InheritedWidget {
  /// 构造
  const AliyunOssUploaderScope({
    Key? key,
    required this.parent,
    required Widget child,
  }) : super(key: key, child: child);

  /// 父节点
  final AliyunOssUploader parent;

  /// 上下文
  static AliyunOssUploaderScope of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<AliyunOssUploaderScope>();
    if (scope == null) {
      throw 'GridItem must be a child widget of Grid';
    }
    return scope;
  }

  @override
  bool updateShouldNotify(AliyunOssUploaderScope oldWidget) {
    return parent != oldWidget.parent;
  }
}
