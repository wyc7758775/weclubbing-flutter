import 'dart:math';

import 'package:aliyun_oos_pro/aliyun_oos_pro.dart';

class AliyunController {
  static final AliyunController _instance = AliyunController._internal();

  Map<String, AliyunListener> taskMap = Map<String, AliyunListener>();

  late String bucket;

  late String endpoint;

  //提供了一个工厂方法来获取该类的实例
  factory AliyunController() {
    return _instance;
  }

  // 通过私有方法_internal()隐藏了构造方法，防止被误创建
  AliyunController._internal() {
    // 初始化
    // init();
  }

  void init(
      {required String serviceUrl,
      required String endpoint,
      int? maxConcurrentRequestCount,
      int? timeoutIntervalForRequest,
      int? timeoutIntervalForResource}) {
    this.endpoint = endpoint;
    AliyunOosPro.init(
      serviceUrl: serviceUrl,
      endpoint: endpoint,
      maxConcurrentRequestCount: maxConcurrentRequestCount,
      timeoutIntervalForRequest: timeoutIntervalForRequest,
      timeoutIntervalForResource: timeoutIntervalForResource,
    );
  }

  void setBase({
    required String bucket,
  }) {
    this.bucket = bucket;
  }

  void upload(String path, AliyunListener listener) {
    final temp = path.split(".");
    final fileName = DateTime.now().millisecondsSinceEpoch.toString() +
        Random().nextInt(1000).toString() +
        "." +
        temp[temp.length - 1];
    final bucketObject = "";
    AliyunOosPro.uploadFile(
        path: path,
        fileName: fileName,
        bucketObject: bucketObject,
        bucket: bucket,
        listener: listener);
  }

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

  void cancel(String taskId) {
    AliyunOosPro.cancel(taskId: taskId);
  }

  String getRemoteUrl(
    String bucketName,
    String objectKey,
  ) {
    final _endpoint = endpoint;
    String _result = '';
    List<String> _endpointArr = [];
    if (_endpoint.startsWith('http://')) {
      _endpointArr = _endpoint.split('http://');
      _endpointArr.removeAt(0);
      _endpointArr.insert(0, '$bucketName.');
      _endpointArr.add('/$objectKey');
      _result = 'http://${_endpointArr.join().replaceAll('//', '/')}';
    } else if (_endpoint.startsWith('https://')) {
      _endpointArr = _endpoint.split('https://');
      _endpointArr.removeAt(0);
      _endpointArr.insert(0, '$bucketName.');
      _endpointArr.add('/$objectKey');
      _result = 'https://${_endpointArr.join().replaceAll('//', '/')}';
    } else {
      _endpointArr.insert(0, '$bucketName.');
      _endpointArr.add('/$objectKey');
      _result = 'https://${_endpointArr.join().replaceAll('//', '/')}';
    }
    return _result;
  }

  String getBaseUrl(
    String bucketName,
  ) {
    final _endpoint = endpoint;
    String _result = '';
    List<String> _endpointArr = [];
    if (_endpoint.startsWith('http://')) {
      _endpointArr = _endpoint.split('http://');
      _endpointArr.removeAt(0);
      _endpointArr.insert(0, '$bucketName.');
      _result = 'http://${_endpointArr.join().replaceAll('//', '/')}';
    } else if (_endpoint.startsWith('https://')) {
      _endpointArr = _endpoint.split('https://');
      _endpointArr.removeAt(0);
      _endpointArr.insert(0, '$bucketName.');
      _result = 'https://${_endpointArr.join().replaceAll('//', '/')}';
    } else {
      _endpointArr.insert(0, '$bucketName.');
      _result = 'https://${_endpointArr.join().replaceAll('//', '/')}';
    }
    return _result;
  }
}
