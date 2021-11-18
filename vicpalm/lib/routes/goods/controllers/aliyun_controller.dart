import 'dart:math';
import 'dart:ui';

import 'package:aliyun_oss/aliyun_oss.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/widgets/uploader/aliyun_oss_uploader.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 阿里云控制器
class AliyunController {
  static final AliyunController _instance = AliyunController._internal();

  /// 工厂
  factory AliyunController() {
    return _instance;
  }

  /// 构造
  AliyunController._internal();

  /// 上传
  void upload(String path, AliyunListener listener) {
    final temp = path.split(".");

    final fileName = DateTime.now().millisecondsSinceEpoch.toString() +
        Random().nextInt(1000).toString() +
        "." +
        temp[temp.length - 1];

    final _item = AliyunOssUploaderItem(path: path);

    AliyunOssUpload().taskMap[_item.uploadId] = listener;

    listener.onCreate(_item.uploadId);

    final request = AliyunOssUploadRequest(
      uploadId: _item.uploadId,
      bucketName: _item.bucketName,
      objectKey: _item.getUploadPath(),
      filePath: _item.path!,
    );

    AliyunOssUpload().upload(request);
  }

  ///
  void pickerFile(
      {required BuildContext context,
      FileType fileType = FileType.image,
      PickerType pickerType = PickerType.all,
      int max = 9,
      AliyunListener? listener,
      Function(List<String> path)? pickBack}) async {
    Map<Permission, PermissionStatus> statuses = await [
      Permission.camera,
      Permission.storage,
    ].request();

    if (statuses[Permission.camera] == PermissionStatus.granted &&
        statuses[Permission.storage] == PermissionStatus.granted) {
      if (fileType == FileType.file || fileType == FileType.sound) {
      } else {
        Get.bottomSheet<dynamic>(Container(
          height: (pickerType == PickerType.all ? 45 * 3 : 45 * 2) +
              MediaQueryData.fromWindow(window).padding.bottom,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
            color: DSColors.white,
          ),
          child: Column(
            children: [
              if (pickerType == PickerType.camera ||
                  pickerType == PickerType.all)
                DSTouchable(
                    onPress: () {
                      _pickerCamera(context, listener, pickBack);
                    },
                    child: Container(
                      height: 45,
                      decoration: BoxDecoration(
                          border: Border(
                              bottom: BorderSide(color: DSColors.color_E5))),
                      child: Center(
                        child: Text(
                          "拍摄",
                          style: TextStyle(color: DSColors.black3),
                        ),
                      ),
                    )),
              if (pickerType == PickerType.gallery ||
                  pickerType == PickerType.all)
                DSTouchable(
                    onPress: () {
                      _pickerGallery(
                          context, fileType, max, listener, pickBack);
                    },
                    child: Container(
                      height: 45,
                      decoration: BoxDecoration(
                          border: Border(
                              bottom: BorderSide(color: DSColors.color_E5))),
                      child: Center(
                        child: Text("相册",
                            style: TextStyle(color: DSColors.black3)),
                      ),
                    )),
              DSTouchable(
                  child: SizedBox(
                height: 45,
                child: Center(
                  child: Text("取消", style: TextStyle(color: DSColors.black3)),
                ),
              )),
            ],
          ),
        ));
      }
    }
  }

  ///
  void _pickerCamera(BuildContext context, AliyunListener? listener,
      Function(List<String> path)? pickBack) async {
    final entity = await CameraPicker.pickFromCamera(context);
    if (entity != null) {
      final file = await entity.file;
      if (file != null) {
        if (listener != null) {
          upload(
              file.path,
              AliyunListener(
                  onCreate: (String taskId) {},
                  onProgress: (String uploadId, int done, int total) {},
                  onSuccess: (String uploadId, String url, String objectKey) {
                    if (url.isNotEmpty) {
                      if (pickBack != null) {
                        pickBack([url]);
                      }
                    }
                  },
                  onError: (String uploadId, String error) {}));
        }
      }
    }
  }

  ///
  void _pickerGallery(BuildContext context, FileType type, int max,
      AliyunListener? listener, Function(List<String> path)? pickBack) async {
    final List<AssetEntity>? assets = await AssetPicker.pickAssets(
      context,
      maxAssets: max,
      requestType: type == FileType.image
          ? RequestType.image
          : type == FileType.video
              ? RequestType.video
              : RequestType.all,
      specialPickerType: SpecialPickerType.wechatMoment,
    );

    List<String> pathList = [];
    for (final element in (assets ?? <AssetEntity>[])) {
      final file = await element.file;
      if (file != null) {
        pathList.add(file.path);
        upload(
            file.path,
            AliyunListener(
                onCreate: (String taskId) {},
                onProgress: (String uploadId, int done, int total) {},
                onSuccess: (String uploadId, String url, String objectKey) {
                  if (url.isNotEmpty) {
                    if (pickBack != null) {
                      pickBack([url]);
                    }
                  }
                },
                onError: (String uploadId, String error) {}));
        // if (listener != null) {
        //   upload(file.path, listener);
        // } else {}
      }
    }
    // if (pickBack != null && pathList.isNotEmpty) {
    //   pickBack(pathList);
    // }
  }

  /*
  void multipartUpload(String path, AliyunListener listener) {
    final temp = path.split(".");
    final fileName = DateTime.now().millisecondsSinceEpoch.toString() +
        Random().nextInt(1000).toString() +
        "." +
        temp[temp.length - 1];
    final bucketObject = "";
    AliyunOosPro.multipartUpload(
        path: path,
        fileName: fileName,
        bucketObject: bucketObject,
        bucket: bucket,
        listener: listener);
  }

   */

  /*
  void download(String url, String path, AliyunListener listener) {
    final temp = url.split(".");
    final fileName = DateTime.now().millisecondsSinceEpoch.toString() +
        Random().nextInt(1000).toString() +
        "." +
        temp[temp.length - 1];
    final objectKey = url.substring(getBaseUrl(bucket).length, url.length);

    path += "/" + fileName;
    AliyunOosPro.download(
        path: path, bucket: bucket, objectKey: objectKey, listener: listener);
  }

   */

  /// 取消
  void cancel(String taskId) {
    if (AliyunOssUpload().taskMap[taskId] == null) {
      return;
    }

    final result = AliyunOssBaseRequest(uploadId: taskId);
    AliyunOssUpload().cancelUpload(result).then((value) {
      AliyunOssUpload().taskMap.remove(taskId);
    });
  }
}
