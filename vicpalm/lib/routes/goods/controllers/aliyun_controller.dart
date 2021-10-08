import 'dart:math';

import 'package:aliyun_oss/aliyun_oss.dart';
import 'package:com_weclubbing_vicpalm/widgets/uploader/aliyun_oss_uploader.dart';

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
