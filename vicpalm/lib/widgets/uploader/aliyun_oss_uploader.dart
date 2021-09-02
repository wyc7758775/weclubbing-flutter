import 'dart:typed_data';
import 'dart:ui';

import 'package:aliyun_oss/aliyun_oss.dart';
import 'package:collection/collection.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/app/controllers/app_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:random_string/random_string.dart';
import 'package:uuid/uuid.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';

// import 'package:wechat_camera_picker/src/widget/camera_picker_viewer.dart';

import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

part 'aliyun_oss_uploader_controller.dart';

part 'aliyun_oss_uploader_hook.dart';

part 'aliyun_oss_uploader_item.dart';

part 'aliyun_oss_uploader_props.dart';

const _uuid = Uuid();

/// 预览、删除回调函数类型
typedef AliyunOssUploadOnPressCallback = void Function(
    List<AliyunOssUploaderItem> value, AliyunOssUploaderItem item, int index);

/// 预览、删除回调函数类型
typedef AliyunOssUploadOnRemoveCallback = void Function(
    List<AliyunOssUploaderItem> value, AliyunOssUploaderItem item);

/// 改变回调函数类型
typedef AliyunOssUploadOnChangeCallback = void Function(
    List<AliyunOssUploaderItem> value);

/// 改变回调函数类型
typedef AliyunOssUploadOnChangeItemCallback = void Function(
    AliyunOssUploaderItem value, int index);

/// 阿里云选择上传
class AliyunOssUploader extends HookWidget {
  /// 构造
  const AliyunOssUploader({
    Key? key,
    this.controller,
    this.props = const DSUploaderProps(value: []),
    this.onPress,
    this.onRemove,
    this.onChange,
    this.onChangeItem,
    this.onChangeUploading,
    this.onChangeSuccess,
    this.onChangeError,
    this.uploaderThemeData,
  }) : super(key: key);

  /// 控制器
  final AliyunOssUploaderController? controller;

  /// 参数
  final DSUploaderProps props;

  /// 预览回调
  final AliyunOssUploadOnPressCallback? onPress;

  /// 删除回调
  final AliyunOssUploadOnRemoveCallback? onRemove;

  /// 数据列表改变回调，包含所有状态
  final AliyunOssUploadOnChangeCallback? onChange;

  /// 数据项改变回调，包含所有状态
  final AliyunOssUploadOnChangeItemCallback? onChangeItem;

  /// 上传数据列表改变回调
  final AliyunOssUploadOnChangeCallback? onChangeUploading;

  /// 上传成功数据列表改变回调
  final AliyunOssUploadOnChangeCallback? onChangeSuccess;

  /// 上传错误数据列表改变回调
  final AliyunOssUploadOnChangeCallback? onChangeError;

  /// 主题
  final DSUploaderThemeData? uploaderThemeData;

  @override
  Widget build(BuildContext context) {
    final _controller = controller ?? useAliyunOssUploaderController(context);
    useEffect(() {
      _controller.maxCount = props.maxCount;
      final _initValue = props.value.length > props.maxCount
          ? props.value.getRange(0, props.maxCount)
          : props.value;
      for (final _item in _initValue) {
        _controller
            .add(AliyunOssUploaderItem.toAliyunOssUploadItem(item: _item));
      }
      AliyunOssUpload().addUploadListener(_controller);
      _controller.setCallback(
        onChange: onChange,
        onChangeItem: onChangeItem,
        onChangeUploading: onChangeUploading,
        onChangeSuccess: onChangeSuccess,
        onChangeError: onChangeError,
      );
      return () {
        AliyunOssUpload().removeUploadListener(_controller);
        _controller.unsetCallback();
      };
    }, [_controller]);
    return DSUploaderTheme.merge(
      data: uploaderThemeData,
      child: _AliyunOssUploaderCPN(
        controller: _controller,
        props: props,
        onPress: onPress,
        onRemove: onRemove,
      ),
    );
  }
}

/// 阿里云选择上传
class _AliyunOssUploaderCPN extends StatelessWidget {
  /// 构造
  const _AliyunOssUploaderCPN({
    Key? key,
    required this.controller,
    required this.props,
    this.onPress,
    this.onRemove,
  }) : super(key: key);

  /// 控制器
  final AliyunOssUploaderController controller;

  /// 参数
  final DSUploaderProps props;

  /// 预览回调
  final AliyunOssUploadOnPressCallback? onPress;

  /// 删除回调
  final AliyunOssUploadOnRemoveCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => DSUploader(
        props: props.merge(
          DSUploaderProps(
            value: [
              for (var _item in controller.value)
                DSUploaderItem(
                  url: _item.url,
                  path: _item.path,
                  data: _item.data,
                  isAudio: _item.isAudio,
                  isVideo: _item.isVideo,
                  status: _item.status,
                  progress: _item.progress,
                ),
              // _getAddButton(),
            ],
            disabled: props.disabled || !controller.canAdd,
            onChoice: () => controller.showActionSheet(),
            onDelete: _handleRemove,
            onPreview: _handlePreview,
          ),
        ),
      ),
    );
  }

  void _handleRemove(DSUploaderItem item, int index) {
    final _item = controller.removeByIndex(index);
    props.onDelete?.call(item, index);
    onRemove?.call(controller._value, _item);
  }

  void _handlePreview(DSUploaderItem item, int index) {
    props.onPreview?.call(item, index);
    onPress?.call(controller.value, controller.value[index], index);
  }
}
